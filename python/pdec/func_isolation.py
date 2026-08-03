import base64
import os
import shutil
import subprocess
import tempfile
from pathlib import Path

from elftools.elf.elffile import ELFFile


class FunctionIsolation:
    """Ghidra-backed function discovery, isolation, and decompilation."""

    def __init__(
        self,
        ghidra_root: str,
        func_name: str = "func0",
        func_entry: int = None,
    ):
        self.ghidra_root = Path(ghidra_root).expanduser().resolve()
        self.func_name = func_name
        self.func_entry = func_entry

    @staticmethod
    def _elf_image_base(fpath: str) -> int:
        """Return the lowest ELF load address used by objdump."""
        with open(fpath, "rb") as f:
            elf = ELFFile(f)
            load_addresses = [
                int(segment["p_vaddr"])
                for segment in elf.iter_segments()
                if segment["p_type"] == "PT_LOAD"
            ]
        return min(load_addresses, default=0)

    def _normalize_ghidra_address(
        self,
        address: int,
        ghidra_image_base: int,
        fpath: str,
    ) -> int:
        """Translate a Ghidra address into the ELF/objdump address space."""
        return address - ghidra_image_base + self._elf_image_base(fpath)

    def _get_ghidra_headless_path(self) -> Path:
        candidates = [
            self.ghidra_root / "support" / "analyzeHeadless",
            self.ghidra_root / "support" / "analyzeHeadless.bat",
        ]

        for path in candidates:
            if path.exists():
                return path

        raise FileNotFoundError(
            "cannot find Ghidra analyzeHeadless under "
            f"{self.ghidra_root / 'support'}"
        )

    @staticmethod
    def _ghidra_env():
        env = os.environ.copy()
        config_root = Path(
            env.get(
                "PDEC_GHIDRA_CONFIG",
                str(Path(tempfile.gettempdir()) / "pdec-ghidra-config"),
            )
        ).expanduser()
        config_root.mkdir(parents=True, exist_ok=True)
        env["XDG_CONFIG_HOME"] = str(config_root)
        if not env.get("JAVA_HOME"):
            java = shutil.which("java")
            if java:
                # .../bin/java -> JDK root.  Setting this also avoids Ghidra
                # trying to persist an interactive JDK choice in ~/.config.
                env["JAVA_HOME"] = str(Path(java).resolve().parent.parent)
        return env

    def infer_func_ranges(self, fpath: str):
        headless = self._get_ghidra_headless_path()
        binary_path = Path(fpath).resolve()

        if not binary_path.is_file():
            raise FileNotFoundError(binary_path)

        java_source = r'''
// InferNamedFunctionRanges.java
//@category PDec

import java.io.BufferedWriter;
import java.io.FileWriter;

import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.address.AddressRange;
import ghidra.program.model.address.AddressRangeIterator;
import ghidra.program.model.address.AddressSetView;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionIterator;
import ghidra.program.model.listing.FunctionManager;

public class InferNamedFunctionRanges extends GhidraScript {
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();

        if (args.length != 3) {
            throw new IllegalArgumentException(
                "usage: InferNamedFunctionRanges.java " +
                "<output-file> <function-name> <entry-or-dash>"
            );
        }

        String outputPath = args[0];
        String targetName = args[1];
        String targetEntry = args[2];

        FunctionManager manager = currentProgram.getFunctionManager();
        FunctionIterator functions = manager.getFunctions(true);

        Function selected = null;

        while (functions.hasNext()) {
            Function function = functions.next();

            if (function == null || function.isExternal()) {
                continue;
            }

            if (!function.getName().equals(targetName)) {
                continue;
            }

            if (
                !targetEntry.equals("-") &&
                !function.getEntryPoint().toString().equalsIgnoreCase(
                    targetEntry
                ) &&
                (
                    function.getEntryPoint().getOffset() -
                    currentProgram.getImageBase().getOffset()
                ) != Long.parseUnsignedLong(targetEntry, 16)
            ) {
                continue;
            }

            AddressSetView body = function.getBody();
            if (body == null || body.isEmpty()) {
                continue;
            }

            selected = function;
            break;
        }

        try (BufferedWriter writer =
                 new BufferedWriter(new FileWriter(outputPath))) {
            writer.write(
                "BASE\t" + currentProgram.getImageBase().toString() + "\n"
            );
            if (selected == null) {
                writer.write("NONE\n");
                return;
            }

            writer.write(
                "FUNC\t" +
                selected.getName() + "\t" +
                selected.getEntryPoint().toString() + "\n"
            );

            AddressRangeIterator ranges =
                selected.getBody().getAddressRanges(true);

            while (ranges.hasNext()) {
                AddressRange range = ranges.next();
                Address start = range.getMinAddress();
                Address maxAddress = range.getMaxAddress();
                Address endExclusive = maxAddress.next();

                if (endExclusive == null) {
                    throw new IllegalStateException(
                        "cannot construct exclusive range end"
                    );
                }

                writer.write(
                    "RANGE\t" +
                    start.toString() + "\t" +
                    endExclusive.toString() + "\n"
                );
            }
        }
    }
}
'''

        with tempfile.TemporaryDirectory(prefix="pdec_ghidra_") as temp_dir:
            temp_path = Path(temp_dir)
            project_dir = temp_path / "project"
            script_dir = temp_path / "scripts"
            result_path = temp_path / "function_ranges.txt"
            log_path = temp_path / "ghidra.log"
            script_log_path = temp_path / "script.log"

            project_dir.mkdir(parents=True, exist_ok=True)
            script_dir.mkdir(parents=True, exist_ok=True)

            script_path = script_dir / "InferNamedFunctionRanges.java"
            script_path.write_text(java_source, encoding="utf-8")

            cmd = [
                str(headless),
                str(project_dir),
                "PDecBoundaryProject",
                "-import",
                str(binary_path),
                "-overwrite",
                "-analysisTimeoutPerFile",
                "300",
                "-scriptPath",
                str(script_dir),
                "-postScript",
                "InferNamedFunctionRanges.java",
                str(result_path),
                self.func_name,
                (
                    f"{self.func_entry:08x}"
                    if self.func_entry is not None
                    else "-"
                ),
                "-log",
                str(log_path),
                "-scriptlog",
                str(script_log_path),
                "-deleteProject",
            ]

            try:
                proc = subprocess.run(
                    cmd,
                    capture_output=True,
                    text=True,
                    timeout=360,
                    env=self._ghidra_env(),
                )
            except subprocess.TimeoutExpired as exc:
                raise RuntimeError(
                    f"Ghidra analysis timed out for {binary_path}"
                ) from exc

            if proc.returncode != 0:
                raise RuntimeError(
                    "Ghidra headless analysis failed\n"
                    f"command: {' '.join(cmd)}\n"
                    f"stdout:\n{proc.stdout[-4000:]}\n"
                    f"stderr:\n{proc.stderr[-4000:]}"
                )

            if not result_path.exists():
                raise RuntimeError(
                    "Ghidra completed without producing a function-range "
                    f"result for {binary_path}\n"
                    f"stdout:\n{proc.stdout[-4000:]}\n"
                    f"stderr:\n{proc.stderr[-4000:]}"
                )

            lines = result_path.read_text(
                encoding="utf-8",
                errors="replace",
            ).splitlines()

            if not lines or not lines[0].startswith("BASE\t"):
                raise RuntimeError(
                    "Ghidra did not report its image base"
                )

            try:
                ghidra_image_base = int(lines[0].split("\t", 1)[1], 16)
            except (IndexError, ValueError) as exc:
                raise RuntimeError(
                    f"invalid Ghidra image base: {lines[0]!r}"
                ) from exc

            lines = lines[1:]
            if not lines or lines[0].strip() == "NONE":
                raise ValueError(
                    "Ghidra did not identify a non-external function named "
                    f"{self.func_name!r} in {binary_path}"
                )

            header = lines[0].split("\t")
            if len(header) != 3 or header[0] != "FUNC":
                raise RuntimeError(
                    f"unexpected Ghidra function header: {lines[0]!r}"
                )

            _, function_name, entry_text = header

            try:
                entry = int(entry_text, 16)
            except ValueError as exc:
                raise RuntimeError(
                    f"invalid Ghidra entry address: {entry_text!r}"
                ) from exc

            ranges = []

            for line in lines[1:]:
                fields = line.split("\t")
                if len(fields) != 3 or fields[0] != "RANGE":
                    raise RuntimeError(
                        f"unexpected Ghidra range output: {line!r}"
                    )

                _, start_text, end_text = fields

                try:
                    start = int(start_text, 16)
                    end = int(end_text, 16)
                except ValueError as exc:
                    raise RuntimeError(
                        "invalid Ghidra range: "
                        f"start={start_text!r}, end={end_text!r}"
                    ) from exc

                if end <= start:
                    raise RuntimeError(
                        f"invalid Ghidra range: {start:#x}-{end:#x}"
                    )

                ranges.append((start, end))

            if not ranges:
                raise RuntimeError(
                    f"Ghidra returned no body ranges for {function_name!r}"
                )

            entry = self._normalize_ghidra_address(
                entry,
                ghidra_image_base,
                fpath,
            )
            ranges = [
                (
                    self._normalize_ghidra_address(
                        start,
                        ghidra_image_base,
                        fpath,
                    ),
                    self._normalize_ghidra_address(
                        end,
                        ghidra_image_base,
                        fpath,
                    ),
                )
                for start, end in ranges
            ]
            ranges.sort()
            return entry, ranges, function_name

    def discover_functions(self, fpath: str):
        """
        Return every non-external function recovered by Ghidra.

        Names are Ghidra's names (including FUN_* names).  Entry addresses
        make namespace/name collisions unambiguous, and body ranges can be
        passed back to DisAssembler so a later apply() does not need to run
        Ghidra analysis a second time.
        """
        headless = self._get_ghidra_headless_path()
        binary_path = Path(fpath).resolve()

        if not binary_path.is_file():
            raise FileNotFoundError(binary_path)

        java_source = r'''
// ListPDecFunctions.java
//@category PDec

import java.io.BufferedWriter;
import java.io.FileWriter;
import java.nio.charset.StandardCharsets;
import java.util.Base64;

import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.AddressRange;
import ghidra.program.model.address.AddressRangeIterator;
import ghidra.program.model.address.AddressSetView;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionIterator;
import ghidra.program.model.listing.FunctionManager;

public class ListPDecFunctions extends GhidraScript {
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length != 1) {
            throw new IllegalArgumentException(
                "usage: ListPDecFunctions.java <output-file>"
            );
        }

        FunctionManager manager = currentProgram.getFunctionManager();
        FunctionIterator functions = manager.getFunctions(true);

        try (BufferedWriter writer =
                 new BufferedWriter(new FileWriter(args[0]))) {
            writer.write(
                "BASE\t" + currentProgram.getImageBase().toString() + "\n"
            );
            while (functions.hasNext()) {
                Function function = functions.next();
                if (function == null || function.isExternal()) {
                    continue;
                }

                AddressSetView body = function.getBody();
                if (body == null || body.isEmpty()) {
                    continue;
                }

                String encodedName = Base64.getEncoder().encodeToString(
                    function.getName().getBytes(StandardCharsets.UTF_8)
                );
                writer.write(
                    "FUNC\t" + encodedName + "\t" +
                    function.getEntryPoint().toString() + "\t" +
                    body.getNumAddresses() + "\t" +
                    (function.isThunk() ? "1" : "0") + "\n"
                );

                AddressRangeIterator ranges =
                    body.getAddressRanges(true);
                while (ranges.hasNext()) {
                    AddressRange range = ranges.next();
                    if (range.getMaxAddress().next() == null) {
                        continue;
                    }
                    writer.write(
                        "RANGE\t" +
                        range.getMinAddress().toString() + "\t" +
                        range.getMaxAddress().next().toString() + "\n"
                    );
                }
            }
        }
    }
}
'''

        with tempfile.TemporaryDirectory(prefix="pdec_ghidra_list_") as temp_dir:
            temp_path = Path(temp_dir)
            project_dir = temp_path / "project"
            script_dir = temp_path / "scripts"
            result_path = temp_path / "functions.txt"
            log_path = temp_path / "ghidra.log"
            script_log_path = temp_path / "script.log"

            project_dir.mkdir(parents=True, exist_ok=True)
            script_dir.mkdir(parents=True, exist_ok=True)
            (script_dir / "ListPDecFunctions.java").write_text(
                java_source,
                encoding="utf-8",
            )

            cmd = [
                str(headless),
                str(project_dir),
                "PDecFunctionListProject",
                "-import",
                str(binary_path),
                "-overwrite",
                "-analysisTimeoutPerFile",
                "300",
                "-scriptPath",
                str(script_dir),
                "-postScript",
                "ListPDecFunctions.java",
                str(result_path),
                "-log",
                str(log_path),
                "-scriptlog",
                str(script_log_path),
                "-deleteProject",
            ]

            try:
                proc = subprocess.run(
                    cmd,
                    capture_output=True,
                    text=True,
                    timeout=360,
                    env=self._ghidra_env(),
                )
            except subprocess.TimeoutExpired as exc:
                raise RuntimeError(
                    f"Ghidra analysis timed out for {binary_path}"
                ) from exc

            if proc.returncode != 0 or not result_path.exists():
                raise RuntimeError(
                    "Ghidra function discovery failed\n"
                    f"command: {' '.join(cmd)}\n"
                    f"stdout:\n{proc.stdout[-4000:]}\n"
                    f"stderr:\n{proc.stderr[-4000:]}"
                )

            functions = []
            current = None
            lines = result_path.read_text(
                encoding="utf-8",
                errors="replace",
            ).splitlines()
            if not lines or not lines[0].startswith("BASE\t"):
                raise RuntimeError(
                    "Ghidra did not report its image base"
                )
            try:
                ghidra_image_base = int(lines[0].split("\t", 1)[1], 16)
            except (IndexError, ValueError) as exc:
                raise RuntimeError(
                    f"invalid Ghidra image base: {lines[0]!r}"
                ) from exc

            address_bias = (
                ghidra_image_base - self._elf_image_base(fpath)
            )
            for line in lines[1:]:
                fields = line.split("\t")
                if fields[0] == "FUNC" and len(fields) == 5:
                    try:
                        name = base64.b64decode(fields[1]).decode("utf-8")
                        entry = int(fields[2], 16) - address_bias
                        size = int(fields[3])
                    except (ValueError, UnicodeDecodeError) as exc:
                        raise RuntimeError(
                            f"invalid Ghidra function record: {line!r}"
                        ) from exc

                    current = {
                        "name": name,
                        "entry": entry,
                        "size": size,
                        "is_thunk": fields[4] == "1",
                        "ranges": [],
                    }
                    functions.append(current)
                elif fields[0] == "RANGE" and len(fields) == 3:
                    if current is None:
                        raise RuntimeError(
                            "Ghidra returned a range before a function"
                        )
                    current["ranges"].append(
                        (
                            int(fields[1], 16) - address_bias,
                            int(fields[2], 16) - address_bias,
                        )
                    )

            functions = [fn for fn in functions if fn["ranges"]]
            functions.sort(key=lambda fn: (fn["entry"], fn["name"]))
            return functions

    def decompile_functions(
        self,
        fpath: str,
        functions,
        timeout: int = None,
    ):
        """
        Decompile many functions in one Ghidra import/analysis run.

        ``functions`` must contain task_name, name, and entry fields.  The
        return value maps every task name to its pseudocode; individual
        failures map to None so a large batch can be resumed or inspected.
        """
        headless = self._get_ghidra_headless_path()
        binary_path = Path(fpath).resolve()
        if not binary_path.is_file():
            raise FileNotFoundError(binary_path)
        functions = list(functions)
        if not functions:
            return {}

        java_source = r'''
// DecompilePDecFunctions.java
//@category PDec

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.FileReader;
import java.io.FileWriter;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionIterator;

public class DecompilePDecFunctions extends GhidraScript {
    private static class Request {
        String task;
        String name;
        long entry;

        Request(String task, String name, long entry) {
            this.task = task;
            this.name = name;
            this.entry = entry;
        }
    }

    private static String key(String name, long entry) {
        return name + "\t" + Long.toUnsignedString(entry, 16);
    }

    private static String encode(String text) {
        return Base64.getEncoder().encodeToString(
            text.getBytes(StandardCharsets.UTF_8)
        );
    }

    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length != 2) {
            throw new IllegalArgumentException(
                "usage: DecompilePDecFunctions.java " +
                "<request-file> <output-file>"
            );
        }

        List<Request> requests = new ArrayList<>();
        try (BufferedReader reader =
                 new BufferedReader(new FileReader(args[0]))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] fields = line.split("\t", -1);
                if (fields.length != 3) {
                    continue;
                }
                String task = new String(
                    Base64.getDecoder().decode(fields[0]),
                    StandardCharsets.UTF_8
                );
                String name = new String(
                    Base64.getDecoder().decode(fields[1]),
                    StandardCharsets.UTF_8
                );
                long entry = Long.parseUnsignedLong(fields[2], 16);
                requests.add(new Request(task, name, entry));
            }
        }

        long imageBase = currentProgram.getImageBase().getOffset();
        Map<String, Request> requested = new HashMap<>();
        for (Request request : requests) {
            requested.put(key(request.name, request.entry), request);
        }

        Map<String, Function> selected = new HashMap<>();
        FunctionIterator iterator = currentProgram
            .getFunctionManager()
            .getFunctions(true);
        while (iterator.hasNext()) {
            Function function = iterator.next();
            if (function == null || function.isExternal()) {
                continue;
            }
            long actual = function.getEntryPoint().getOffset();
            String name = function.getName();
            Request request = requested.get(key(name, actual));
            if (request == null) {
                request = requested.get(key(name, actual - imageBase));
            }
            if (request != null) {
                selected.put(request.task, function);
            }
        }

        try (BufferedWriter writer =
                 new BufferedWriter(new FileWriter(args[1]))) {
            DecompInterface decompiler = new DecompInterface();
            try {
                decompiler.openProgram(currentProgram);
                for (Request request : requests) {
                    if (monitor.isCancelled()) {
                        break;
                    }
                    Function function = selected.get(request.task);
                    String status;
                    String content;
                    if (function == null) {
                        status = "ERROR";
                        content = "function not found";
                    } else {
                        DecompileResults result =
                            decompiler.decompileFunction(
                                function,
                                120,
                                monitor
                            );
                        if (
                            !result.decompileCompleted() ||
                            result.getDecompiledFunction() == null
                        ) {
                            status = "ERROR";
                            content = result.getErrorMessage();
                        } else {
                            status = "OK";
                            content = result
                                .getDecompiledFunction()
                                .getC();
                        }
                    }
                    writer.write(
                        encode(request.task) + "\t" +
                        status + "\t" +
                        encode(content == null ? "" : content) + "\n"
                    );
                    writer.flush();
                }
            } finally {
                decompiler.dispose();
            }
        }
    }
}
'''

        with tempfile.TemporaryDirectory(
            prefix="pdec_ghidra_decompile_batch_"
        ) as temp_dir:
            temp_path = Path(temp_dir)
            project_dir = temp_path / "project"
            script_dir = temp_path / "scripts"
            request_path = temp_path / "requests.tsv"
            result_path = temp_path / "pseudocode.tsv"
            log_path = temp_path / "ghidra.log"
            script_log_path = temp_path / "script.log"
            project_dir.mkdir(parents=True, exist_ok=True)
            script_dir.mkdir(parents=True, exist_ok=True)
            (script_dir / "DecompilePDecFunctions.java").write_text(
                java_source,
                encoding="utf-8",
            )
            with request_path.open("w", encoding="utf-8") as stream:
                for function in functions:
                    task = str(function["task_name"])
                    name = str(function["name"])
                    stream.write(
                        f"{base64.b64encode(task.encode()).decode()}\t"
                        f"{base64.b64encode(name.encode()).decode()}\t"
                        f"{int(function['entry']):x}\n"
                    )

            cmd = [
                str(headless),
                str(project_dir),
                "PDecBatchDecompileProject",
                "-import",
                str(binary_path),
                "-overwrite",
                "-analysisTimeoutPerFile",
                "300",
                "-scriptPath",
                str(script_dir),
                "-postScript",
                "DecompilePDecFunctions.java",
                str(request_path),
                str(result_path),
                "-log",
                str(log_path),
                "-scriptlog",
                str(script_log_path),
                "-deleteProject",
            ]
            effective_timeout = (
                timeout
                if timeout is not None
                else max(900, len(functions) * 30)
            )
            try:
                proc = subprocess.run(
                    cmd,
                    capture_output=True,
                    text=True,
                    timeout=effective_timeout,
                    env=self._ghidra_env(),
                )
            except subprocess.TimeoutExpired as exc:
                raise RuntimeError(
                    "Ghidra batch pseudocode extraction timed out"
                ) from exc

            if proc.returncode != 0 or not result_path.exists():
                raise RuntimeError(
                    "Ghidra batch pseudocode extraction failed\n"
                    f"stdout:\n{proc.stdout[-4000:]}\n"
                    f"stderr:\n{proc.stderr[-4000:]}"
                )

            outputs = {
                str(function["task_name"]): None
                for function in functions
            }
            for line in result_path.read_text(
                encoding="utf-8",
                errors="replace",
            ).splitlines():
                fields = line.split("\t", 2)
                if len(fields) != 3:
                    continue
                try:
                    task = base64.b64decode(fields[0]).decode("utf-8")
                    content = base64.b64decode(fields[2]).decode("utf-8")
                except (ValueError, UnicodeDecodeError):
                    continue
                if fields[1] == "OK" and task in outputs:
                    outputs[task] = content
            return outputs

    def decompile_function(
        self,
        fpath: str,
        func_name: str,
        func_entry: int,
    ) -> str:
        """Return Ghidra's C pseudocode for one recovered function."""
        headless = self._get_ghidra_headless_path()
        binary_path = Path(fpath).resolve()
        if not binary_path.is_file():
            raise FileNotFoundError(binary_path)

        java_source = r'''
// DecompilePDecFunction.java
//@category PDec

import java.io.BufferedWriter;
import java.io.FileWriter;
import java.nio.charset.StandardCharsets;
import java.util.Base64;

import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionIterator;

public class DecompilePDecFunction extends GhidraScript {
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length != 3) {
            throw new IllegalArgumentException(
                "usage: DecompilePDecFunction.java " +
                "<output-file> <function-name> <entry>"
            );
        }

        String outputPath = args[0];
        String targetName = args[1];
        long requested = Long.parseUnsignedLong(args[2], 16);
        long imageBase = currentProgram.getImageBase().getOffset();
        Function selected = null;
        FunctionIterator functions = currentProgram
            .getFunctionManager()
            .getFunctions(true);

        while (functions.hasNext()) {
            Function function = functions.next();
            if (function == null || function.isExternal()) {
                continue;
            }
            long actual = function.getEntryPoint().getOffset();
            if (
                function.getName().equals(targetName) &&
                (actual == requested || actual - imageBase == requested)
            ) {
                selected = function;
                break;
            }
        }

        String status;
        String content;
        if (selected == null) {
            status = "ERROR";
            content = "function not found";
        } else {
            DecompInterface decompiler = new DecompInterface();
            try {
                decompiler.openProgram(currentProgram);
                DecompileResults result = decompiler.decompileFunction(
                    selected,
                    120,
                    monitor
                );
                if (
                    !result.decompileCompleted() ||
                    result.getDecompiledFunction() == null
                ) {
                    status = "ERROR";
                    content = result.getErrorMessage();
                } else {
                    status = "OK";
                    content = result.getDecompiledFunction().getC();
                }
            } finally {
                decompiler.dispose();
            }
        }

        String encoded = Base64.getEncoder().encodeToString(
            content.getBytes(StandardCharsets.UTF_8)
        );
        try (BufferedWriter writer =
                 new BufferedWriter(new FileWriter(outputPath))) {
            writer.write(status + "\t" + encoded + "\n");
        }
    }
}
'''

        with tempfile.TemporaryDirectory(
            prefix="pdec_ghidra_decompile_"
        ) as temp_dir:
            temp_path = Path(temp_dir)
            project_dir = temp_path / "project"
            script_dir = temp_path / "scripts"
            result_path = temp_path / "pseudocode.txt"
            log_path = temp_path / "ghidra.log"
            script_log_path = temp_path / "script.log"
            project_dir.mkdir(parents=True, exist_ok=True)
            script_dir.mkdir(parents=True, exist_ok=True)
            (script_dir / "DecompilePDecFunction.java").write_text(
                java_source,
                encoding="utf-8",
            )

            cmd = [
                str(headless),
                str(project_dir),
                "PDecDecompileProject",
                "-import",
                str(binary_path),
                "-overwrite",
                "-analysisTimeoutPerFile",
                "300",
                "-scriptPath",
                str(script_dir),
                "-postScript",
                "DecompilePDecFunction.java",
                str(result_path),
                func_name,
                f"{func_entry:x}",
                "-log",
                str(log_path),
                "-scriptlog",
                str(script_log_path),
                "-deleteProject",
            ]
            try:
                proc = subprocess.run(
                    cmd,
                    capture_output=True,
                    text=True,
                    timeout=420,
                    env=self._ghidra_env(),
                )
            except subprocess.TimeoutExpired as exc:
                raise RuntimeError(
                    f"Ghidra decompilation timed out for {func_name!r}"
                ) from exc

            if proc.returncode != 0 or not result_path.exists():
                raise RuntimeError(
                    "Ghidra pseudocode extraction failed\n"
                    f"stdout:\n{proc.stdout[-4000:]}\n"
                    f"stderr:\n{proc.stderr[-4000:]}"
                )

            fields = result_path.read_text(
                encoding="utf-8",
                errors="replace",
            ).strip().split("\t", 1)
            if len(fields) != 2:
                raise RuntimeError("invalid Ghidra pseudocode result")
            try:
                content = base64.b64decode(fields[1]).decode("utf-8")
            except (ValueError, UnicodeDecodeError) as exc:
                raise RuntimeError(
                    "invalid Ghidra pseudocode encoding"
                ) from exc
            if fields[0] != "OK":
                raise RuntimeError(
                    content or "Ghidra could not decompile the function"
                )
            return content

