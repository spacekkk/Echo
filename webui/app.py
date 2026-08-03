#!/usr/bin/env python3
"""Local web interface for exploring and running PDec."""

from __future__ import annotations

import argparse
import difflib
import hashlib
import os
import re
import shlex
import shutil
import sys
import tempfile
import threading
import traceback
import uuid
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from flask import Flask, jsonify, render_template, request
from werkzeug.utils import secure_filename


REPO_ROOT = Path(__file__).resolve().parents[1]
PYTHON_ROOT = REPO_ROOT / "python"
GHIDRA_ROOT = REPO_ROOT / "thirdparty" / "ghidra_11.4.2_PUBLIC"
if str(PYTHON_ROOT) not in sys.path:
    sys.path.insert(0, str(PYTHON_ROOT))

from pdec.configs import Config  # noqa: E402
from pdec.compiler import CompilationError, Compiler  # noqa: E402
from pdec.decompiler import Decompiler  # noqa: E402
from pdec.disassembler import DisAssembler  # noqa: E402
from pdec.utils import edit_dist, gen_diff  # noqa: E402


DATA_ROOT = Path(
    os.environ.get(
        "PDEC_WEB_DATA",
        str(Path(tempfile.gettempdir()) / "pdec-web"),
    )
).expanduser().resolve()
UPLOAD_ROOT = DATA_ROOT / "uploads"
JOB_ROOT = DATA_ROOT / "jobs"
UPLOAD_ROOT.mkdir(parents=True, exist_ok=True)
JOB_ROOT.mkdir(parents=True, exist_ok=True)

app = Flask(__name__, static_folder="static", template_folder="templates")
app.config["MAX_CONTENT_LENGTH"] = 2 * 1024 * 1024 * 1024

STATE_LOCK = threading.RLock()
BINARIES: dict[str, dict] = {}
JOBS: dict[str, dict] = {}
JOB_CANCEL_EVENTS: dict[str, threading.Event] = {}
JOB_FUTURES: dict[str, object] = {}
JOB_DECOMPILERS: dict[str, Decompiler] = {}
WORKER = ThreadPoolExecutor(max_workers=1, thread_name_prefix="pdec-web")


class JobCancelled(RuntimeError):
    pass


def _json_error(message: str, status: int = 400):
    return jsonify({"error": message}), status


def _clean_build_diagnostic(text: str) -> str:
    text = re.sub(
        r"/tmp/(?:tmp|pdec_)[^/\s:]+",
        "<build>",
        text or "",
    )
    return text.strip()[-20000:]


def _is_elf(path: Path) -> bool:
    try:
        with path.open("rb") as stream:
            return stream.read(4) == b"\x7fELF"
    except OSError:
        return False


def _binary_id(path: Path) -> str:
    stat = path.stat()
    raw = f"{path.resolve()}:{stat.st_size}:{stat.st_mtime_ns}".encode()
    return hashlib.sha256(raw).hexdigest()[:16]


def _register_binary(path: Path, display_path: str | None = None) -> dict:
    path = path.resolve()
    binary_id = _binary_id(path)
    item = {
        "id": binary_id,
        "name": path.name,
        "path": str(path),
        "display_path": display_path or str(path),
        "size": path.stat().st_size,
        "functions": None,
        "assemblies": {},
        "pseudocode": {},
        "discovery_error": None,
    }
    with STATE_LOCK:
        existing = BINARIES.get(binary_id)
        if existing and existing.get("functions") is not None:
            item["functions"] = existing["functions"]
            item["assemblies"] = existing.get("assemblies", {})
            item["pseudocode"] = existing.get("pseudocode", {})
        BINARIES[binary_id] = item
    return _public_binary(item)


def _public_binary(item: dict) -> dict:
    return {
        "id": item["id"],
        "name": item["name"],
        "display_path": item["display_path"],
        "size": item["size"],
        "function_count": (
            len(item["functions"])
            if item.get("functions") is not None
            else None
        ),
        "discovery_error": item.get("discovery_error"),
    }


def _scan_path(path: Path) -> list[dict]:
    if not path.exists():
        raise FileNotFoundError(f"Path does not exist: {path}")

    candidates = [path] if path.is_file() else sorted(
        item for item in path.rglob("*") if item.is_file()
    )
    binaries = []
    for candidate in candidates:
        if _is_elf(candidate):
            binaries.append(_register_binary(candidate))
    return binaries


def _public_function(fn: dict) -> dict:
    return {
        "id": f"{fn['entry']:x}",
        "name": fn["name"],
        "entry": fn["entry"],
        "entry_hex": f"0x{fn['entry']:x}",
        "size": fn["size"],
        "is_thunk": fn["is_thunk"],
        "range_count": len(fn["ranges"]),
    }


def _get_binary(binary_id: str) -> dict:
    with STATE_LOCK:
        item = BINARIES.get(binary_id)
    if item is None:
        raise KeyError(f"Binary not found: {binary_id}")
    return item


def _discover(item: dict) -> list[dict]:
    with STATE_LOCK:
        if item.get("functions") is not None:
            return item["functions"]

    disassembler = DisAssembler(
        ghidra_root=str(GHIDRA_ROOT),
    )
    functions = disassembler.discover_functions(item["path"])
    with STATE_LOCK:
        item["functions"] = functions
        item["discovery_error"] = None
    return functions


def _extract_function_assembly(item: dict, fn: dict) -> str:
    entry = fn["entry"]
    with STATE_LOCK:
        cached = item.get("assemblies", {}).get(entry)
    if cached is not None:
        return cached

    disassembler = DisAssembler(
        data_info=True,
        func_name=fn["name"],
        func_entry=entry,
        func_ranges=fn["ranges"],
        infer_bound=True,
        ghidra_root=str(GHIDRA_ROOT),
    )
    assembly = disassembler.apply(item["path"])
    with STATE_LOCK:
        item.setdefault("assemblies", {})[entry] = assembly
    return assembly


def _extract_function_pseudocode(item: dict, fn: dict) -> str:
    entry = fn["entry"]
    with STATE_LOCK:
        cached = item.get("pseudocode", {}).get(entry)
    if cached is not None:
        return cached

    decompiler = DisAssembler(ghidra_root=str(GHIDRA_ROOT))
    pseudocode = decompiler.decompile_function(
        item["path"],
        fn["name"],
        entry,
    )
    with STATE_LOCK:
        item.setdefault("pseudocode", {})[entry] = pseudocode
    return pseudocode


def _normalize_target_asm(asm: str) -> str:
    """The model/compiler contract expects the selected function as func0."""
    lines = asm.splitlines()
    if lines:
        lines[0] = "func0"
    return "\n".join(lines)


def _side_by_side_diff(truth: str, predicted: str | None) -> list[dict]:
    left = truth.splitlines()
    right = (predicted or "").splitlines()
    matcher = difflib.SequenceMatcher(a=left, b=right, autojunk=False)
    rows = []
    left_no = 1
    right_no = 1

    for tag, i1, i2, j1, j2 in matcher.get_opcodes():
        span = max(i2 - i1, j2 - j1)
        for offset in range(span):
            left_text = left[i1 + offset] if i1 + offset < i2 else ""
            right_text = right[j1 + offset] if j1 + offset < j2 else ""
            rows.append(
                {
                    "kind": tag,
                    "left_no": left_no if left_text else None,
                    "left": left_text,
                    "right_no": right_no if right_text else None,
                    "right": right_text,
                }
            )
            if left_text:
                left_no += 1
            if right_text:
                right_no += 1
    return rows


def _unified_diff_rows(recompiled: str | None, target: str) -> list[dict]:
    if recompiled is None:
        return []
    lines = difflib.unified_diff(
        recompiled.splitlines(),
        target.splitlines(),
        fromfile="recompiled.asm",
        tofile="target.asm",
        lineterm="",
    )
    rows = []
    for line in lines:
        if line.startswith("---") or line.startswith("+++"):
            kind = "file"
        elif line.startswith("@@"):
            kind = "hunk"
        elif line.startswith("-"):
            kind = "delete"
        elif line.startswith("+"):
            kind = "insert"
        else:
            kind = "context"
        rows.append({"kind": kind, "text": line})
    return rows


def _set_job(job_id: str, **changes):
    with STATE_LOCK:
        job = JOBS[job_id]
        if job.get("status") == "cancelled" and changes.get("status") != "cancelled":
            return
        job.update(changes)


def _check_job_cancelled(job_id: str):
    with STATE_LOCK:
        event = JOB_CANCEL_EVENTS.get(job_id)
    if event is not None and event.is_set():
        raise JobCancelled("Decompilation cancelled")


def _run_decompile_job(job_id: str, payload: dict):
    job_dir = JOB_ROOT / job_id
    job_dir.mkdir(parents=True, exist_ok=True)
    try:
        _check_job_cancelled(job_id)
        binary = _get_binary(payload["binary_id"])
        functions = _discover(binary)
        by_entry = {fn["entry"]: fn for fn in functions}
        selected = []
        for value in payload["entries"]:
            entry = int(value)
            if entry not in by_entry:
                raise ValueError(f"Ghidra function entry does not exist: 0x{entry:x}")
            selected.append(by_entry[entry])

        _set_job(
            job_id,
            status="running",
            stage="disassembling",
            message=f"Extracting assembly for {len(selected)} functions…",
            progress=8,
        )

        task_names = []
        target_asms = []
        metadata = {}
        skipped = []
        for index, fn in enumerate(selected):
            _check_job_cancelled(job_id)
            task_name = f"fn_{fn['entry']:x}"
            try:
                asm = _normalize_target_asm(
                    _extract_function_assembly(binary, fn)
                )
                task_names.append(task_name)
                target_asms.append(asm)
                metadata[task_name] = fn
            except Exception as exc:
                skipped.append(
                    {
                        "name": fn["name"],
                        "entry": fn["entry"],
                        "error": str(exc),
                    }
                )
            _set_job(
                job_id,
                progress=8 + int(17 * (index + 1) / len(selected)),
            )

        if not task_names:
            raise RuntimeError("Assembly extraction failed for every selected function")

        _check_job_cancelled(job_id)
        config = None
        if payload["configuration_mode"] == "known":
            config = Config(
                compiler=payload["compiler"],
                flags=shlex.split(payload["compiler_flags"]),
            )
        _set_job(
            job_id,
            stage="neural_decompile",
            message="Generating and recompiling candidate C code…",
            progress=28,
        )

        decompiler = Decompiler(
            server=payload["server"],
            model_name=payload["model_name"],
            n_gpus=payload["n_gpus"],
            save_dir=str(job_dir / "decompiler"),
        )
        with STATE_LOCK:
            JOB_DECOMPILERS[job_id] = decompiler
        _check_job_cancelled(job_id)
        decompiler.set_tasks(task_names, target_asms, config=config)
        decompiler.apply_neural_decompile(
            n_repeats=payload["init_repeat"],
            rounds=payload["init_rounds"],
            temperature=payload["temperature"],
        )
        _check_job_cancelled(job_id)

        if payload["repair_rounds"] > 0:
            _set_job(
                job_id,
                stage="neural_repair",
                message="Repairing candidates from the assembly difference…",
                progress=70,
            )
            decompiler.apply_neural_repair(
                topk=payload["topk"],
                n_repeats=payload["repair_repeat"],
                rounds=payload["repair_rounds"],
            )
            _check_job_cancelled(job_id)

        _set_job(
            job_id,
            stage="finalizing",
            message="Preparing the best code and assembly difference…",
            progress=92,
        )
        results = []
        for task_name in task_names:
            _check_job_cancelled(job_id)
            instance = decompiler.instances[task_name]
            code, distance = instance.find_best()
            predicted_asm = instance.code2asm.get(code) if code else None
            fn = metadata[task_name]
            results.append(
                {
                    "id": task_name,
                    "name": fn["name"],
                    "entry": fn["entry"],
                    "entry_hex": f"0x{fn['entry']:x}",
                    "size": fn["size"],
                    "code": code,
                    "distance": None if code is None else distance,
                    "solved": bool(code is not None and distance == 0),
                    "config": (
                        instance.best_config.to_str()
                        if instance.best_config is not None
                        else None
                    ),
                    "target_asm": instance.asm,
                    "predicted_asm": predicted_asm,
                    "unified_diff": (
                        gen_diff(instance.asm, predicted_asm)
                        if predicted_asm is not None
                        else ""
                    ),
                    "diff_rows": _side_by_side_diff(
                        instance.asm,
                        predicted_asm,
                    ),
                    "unified_rows": (
                        _unified_diff_rows(predicted_asm, instance.asm)
                        if predicted_asm is not None
                        else []
                    ),
                }
            )

        _set_job(
            job_id,
            status="completed",
            stage="completed",
            message=f"Completed {len(results)} functions",
            progress=100,
            results=results,
            skipped=skipped,
        )
    except JobCancelled:
        _set_job(
            job_id,
            status="cancelled",
            stage="cancelled",
            message="Decompilation cancelled",
        )
    except Exception as exc:
        _set_job(
            job_id,
            status="failed",
            stage="failed",
            message=str(exc),
            error=str(exc),
            traceback=traceback.format_exc(),
        )
    finally:
        with STATE_LOCK:
            JOB_DECOMPILERS.pop(job_id, None)


@app.get("/")
def index():
    return render_template("index.html")


@app.get("/api/health")
def health():
    return jsonify(
        {
            "ok": True,
            "ghidra": GHIDRA_ROOT.exists(),
            "data_root": str(DATA_ROOT),
            "default_server": os.environ.get(
                "PDEC_MODEL_SERVER",
                "http://localhost:8000",
            ),
            "default_model": os.environ.get(
                "PDEC_MODEL_NAME",
                "pdec-1.3b",
            ),
            "default_compiler": os.environ.get("DEFAULT_CC", "gcc-12"),
            "default_flags": os.environ.get("DEFAULT_CC_FLAG", "-O3"),
            "default_configuration_mode": os.environ.get(
                "PDEC_CONFIGURATION_MODE",
                "unknown",
            ),
        }
    )


@app.post("/api/binaries/path")
def add_local_path():
    payload = request.get_json(silent=True) or {}
    raw_path = str(payload.get("path", "")).strip()
    if not raw_path:
        return _json_error("Enter a binary or directory path")
    try:
        binaries = _scan_path(Path(raw_path).expanduser())
    except (OSError, ValueError) as exc:
        return _json_error(str(exc))
    if not binaries:
        return _json_error("No ELF binaries were found at this path")
    return jsonify({"binaries": binaries})


@app.post("/api/binaries/upload")
def upload_binaries():
    files = request.files.getlist("files")
    if not files:
        return _json_error("No files were received")

    upload_dir = UPLOAD_ROOT / uuid.uuid4().hex
    upload_dir.mkdir(parents=True, exist_ok=True)
    binaries = []
    for index, storage in enumerate(files):
        original = storage.filename or f"binary-{index}"
        safe_name = secure_filename(Path(original).name) or f"binary-{index}"
        target = upload_dir / f"{index:04d}-{safe_name}"
        storage.save(target)
        if _is_elf(target):
            binaries.append(_register_binary(target, original))
        else:
            target.unlink(missing_ok=True)

    if not binaries:
        shutil.rmtree(upload_dir, ignore_errors=True)
        return _json_error("The selected files contain no ELF binaries")
    return jsonify({"binaries": binaries})


@app.get("/api/binaries/<binary_id>/functions")
def list_functions(binary_id: str):
    try:
        binary = _get_binary(binary_id)
        functions = _discover(binary)
    except (KeyError, OSError, RuntimeError, ValueError) as exc:
        with STATE_LOCK:
            if binary_id in BINARIES:
                BINARIES[binary_id]["discovery_error"] = str(exc)
        return _json_error(str(exc), 500)
    return jsonify(
        {
            "binary": _public_binary(binary),
            "functions": [_public_function(fn) for fn in functions],
        }
    )


@app.get("/api/binaries/<binary_id>/functions/<int:entry>/assembly")
def get_function_assembly(binary_id: str, entry: int):
    try:
        binary = _get_binary(binary_id)
        functions = _discover(binary)
        fn = next(
            (candidate for candidate in functions
             if candidate["entry"] == entry),
            None,
        )
        if fn is None:
            return _json_error(f"Function entry does not exist: 0x{entry:x}", 404)
        assembly = _extract_function_assembly(binary, fn)
    except (KeyError, OSError, RuntimeError, ValueError) as exc:
        return _json_error(str(exc), 500)
    return jsonify(
        {
            "function": _public_function(fn),
            "assembly": assembly,
        }
    )


@app.get("/api/binaries/<binary_id>/functions/<int:entry>/pseudocode")
def get_function_pseudocode(binary_id: str, entry: int):
    try:
        binary = _get_binary(binary_id)
        functions = _discover(binary)
        fn = next(
            (candidate for candidate in functions
             if candidate["entry"] == entry),
            None,
        )
        if fn is None:
            return _json_error(f"Function entry does not exist: 0x{entry:x}", 404)
        pseudocode = _extract_function_pseudocode(binary, fn)
    except (KeyError, OSError, RuntimeError, ValueError) as exc:
        return _json_error(str(exc), 500)
    return jsonify(
        {
            "function": _public_function(fn),
            "pseudocode": pseudocode,
        }
    )


@app.post("/api/jobs")
def create_job():
    payload = request.get_json(silent=True) or {}
    try:
        binary_id = str(payload["binary_id"])
        _get_binary(binary_id)
        entries = [int(value) for value in payload["entries"]]
        if not entries:
            raise ValueError("Select at least one function")
    except (KeyError, TypeError, ValueError) as exc:
        return _json_error(str(exc))

    normalized = {
        "binary_id": binary_id,
        "entries": entries,
        "configuration_mode": (
            "known"
            if str(payload.get("configuration_mode", "unknown")).lower()
            == "known"
            else "unknown"
        ),
        "server": str(payload.get("server", "http://localhost:8000")).rstrip("/"),
        "model_name": str(payload.get("model_name", "pdec-1.3b")),
        "compiler": str(payload.get("compiler", "gcc-12")),
        "compiler_flags": str(payload.get("compiler_flags", "-O3")),
        "n_gpus": max(1, int(payload.get("n_gpus", 1))),
        "init_repeat": max(1, int(payload.get("init_repeat", 2))),
        "init_rounds": max(1, int(payload.get("init_rounds", 2))),
        "repair_repeat": max(1, int(payload.get("repair_repeat", 1))),
        "repair_rounds": max(0, int(payload.get("repair_rounds", 1))),
        "topk": max(1, int(payload.get("topk", 5))),
        "temperature": float(payload.get("temperature", 0.8)),
    }
    job_id = uuid.uuid4().hex
    job = {
        "id": job_id,
        "status": "queued",
        "stage": "queued",
        "message": "Job queued",
        "progress": 0,
        "results": [],
        "skipped": [],
        "error": None,
    }
    with STATE_LOCK:
        JOBS[job_id] = job
        JOB_CANCEL_EVENTS[job_id] = threading.Event()
    future = WORKER.submit(_run_decompile_job, job_id, normalized)
    with STATE_LOCK:
        JOB_FUTURES[job_id] = future
    return jsonify(job), 202


@app.get("/api/jobs/<job_id>")
def get_job(job_id: str):
    with STATE_LOCK:
        job = JOBS.get(job_id)
        snapshot = dict(job) if job else None
    if snapshot is None:
        return _json_error("Job not found", 404)
    snapshot.pop("traceback", None)
    return jsonify(snapshot)


@app.post("/api/jobs/<job_id>/cancel")
def cancel_job(job_id: str):
    with STATE_LOCK:
        job = JOBS.get(job_id)
        if job is None:
            return _json_error("Job not found", 404)
        if job["status"] == "cancelled":
            return jsonify(dict(job))
        if job["status"] not in {"queued", "running"}:
            return _json_error("Job is no longer running", 409)
        event = JOB_CANCEL_EVENTS.get(job_id)
        future = JOB_FUTURES.get(job_id)
        decompiler = JOB_DECOMPILERS.get(job_id)
        if event is not None:
            event.set()
        job.update(
            status="cancelled",
            stage="cancelled",
            message="Decompilation cancelled",
        )
        snapshot = dict(job)

    if future is not None:
        future.cancel()
    if decompiler is not None:
        client = getattr(getattr(decompiler, "model", None), "client", None)
        close = getattr(client, "close", None)
        if callable(close):
            try:
                close()
            except Exception:
                pass
    return jsonify(snapshot)


@app.post("/api/jobs/<job_id>/recompile")
def recompile_edited_code(job_id: str):
    payload = request.get_json(silent=True) or {}
    code = str(payload.get("code", "")).strip()
    result_id = str(payload.get("result_id", ""))
    if not code:
        return _json_error("Edited code cannot be empty")
    if not result_id:
        return _json_error("Function result ID is required")

    with STATE_LOCK:
        job = JOBS.get(job_id)
        result = next(
            (
                item
                for item in (job.get("results", []) if job else [])
                if item["id"] == result_id
            ),
            None,
        )
        result_snapshot = dict(result) if result else None

    if job is None:
        return _json_error("Job not found", 404)
    if result_snapshot is None:
        return _json_error("Function result not found", 404)

    config = Config()
    override_compiler = str(payload.get("compiler", "")).strip()
    override_flags = payload.get("compiler_flags")
    config_text = result_snapshot.get("config")
    try:
        if override_compiler and override_flags is not None:
            config.compiler = override_compiler
            config.flags = shlex.split(str(override_flags))
        elif config_text:
            config.from_str(config_text)
        else:
            config.from_code(code)
        if config.compiler is None or config.flags is None:
            raise ValueError(
                "Unable to determine the compiler configuration; preserve the "
                "// Config: ... line or use Known configuration"
            )
    except (AssertionError, ValueError) as exc:
        return _json_error(str(exc))

    try:
        predicted_asm = Compiler().apply(
            code,
            config,
            raise_on_error=True,
        )
    except CompilationError as exc:
        command = " ".join(
            shlex.quote(part)
            for part in exc.command
        )
        diagnostics = {
            "stage": exc.stage,
            "command": _clean_build_diagnostic(command),
            "stderr": _clean_build_diagnostic(exc.stderr),
            "stdout": _clean_build_diagnostic(exc.stdout),
        }
        detail = (
            diagnostics["stderr"]
            or diagnostics["stdout"]
            or str(exc)
        )
        return jsonify(
            {
                "error": "Edited code compilation failed",
                "detail": detail,
                "diagnostics": diagnostics,
            }
        ), 422
    except Exception as exc:
        return jsonify(
            {
                "error": "Unable to start the compiler",
                "detail": str(exc),
                "diagnostics": {
                    "stage": "configuration",
                    "command": "",
                    "stderr": str(exc),
                    "stdout": "",
                },
            }
        ), 422

    distance = round(
        edit_dist(
            result_snapshot["target_asm"],
            predicted_asm,
        ),
        4,
    )

    updated = {
        "code": code,
        "distance": distance,
        "solved": distance == 0,
        "config": config.to_str(),
        "predicted_asm": predicted_asm,
        "unified_diff": gen_diff(
            result_snapshot["target_asm"],
            predicted_asm,
        ),
        "diff_rows": _side_by_side_diff(
            result_snapshot["target_asm"],
            predicted_asm,
        ),
        "unified_rows": _unified_diff_rows(
            predicted_asm,
            result_snapshot["target_asm"],
        ),
    }
    with STATE_LOCK:
        result.update(updated)

    return jsonify(
        {
            "result_id": result_id,
            **updated,
        }
    )


def main():
    parser = argparse.ArgumentParser(description="PDec local web UI")
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=7860)
    parser.add_argument("--debug", action="store_true")
    args = parser.parse_args()
    app.run(
        host=args.host,
        port=args.port,
        debug=args.debug,
        threaded=True,
        use_reloader=False,
    )


if __name__ == "__main__":
    main()
