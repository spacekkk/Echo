import argparse
import sys
import subprocess
from pathlib import Path
from tqdm import tqdm


def run(cmd):
    return subprocess.run(cmd, capture_output=True, text=True)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--src-dir", default="../../benchmarks/synthesis/.c")
    parser.add_argument("--norm-script", default="norm.py")
    parser.add_argument("--python-bin", default=sys.executable)
    parser.add_argument("--clang-lib", default="/usr/lib/llvm-14/lib/libclang.so.1")
    parser.add_argument("--cc", default="gcc")
    parser.add_argument("--work-dir", default="norm_check")
    args = parser.parse_args()


    src_dir = Path(args.src_dir)
    work_dir = Path(args.work_dir)
    out_dir = work_dir / "out"
    log_dir = work_dir / "log"

    out_dir.mkdir(parents=True, exist_ok=True)
    log_dir.mkdir(parents=True, exist_ok=True)

    files = sorted(src_dir.rglob("*.c"))
    total = 0
    ok = 0
    fail = 0

    for src in tqdm(files):
        total += 1
        rel = src.relative_to(src_dir)
        case_dir = out_dir / rel.parent / src.stem
        case_dir.mkdir(parents=True, exist_ok=True)

        norm_c = case_dir / "norm.c"
        norm_o = case_dir / "norm.o"

        p1 = run([
            args.python_bin,
            args.norm_script,
            "--input", str(src),
            "--output", str(norm_c),
            "--clang-lib", args.clang_lib,
        ])

        if p1.returncode != 0 or not norm_c.exists():
            fail += 1
            log_path = log_dir / f"{rel.as_posix().replace('/', '__')}.normalize.log"
            log_path.parent.mkdir(parents=True, exist_ok=True)
            log_path.write_text(
                f"normalize failed\ncmd: {' '.join(map(str, [args.python_bin, args.norm_script, '--input', src, '--output', norm_c, '--clang-lib', args.clang_lib]))}\n\nstdout:\n{p1.stdout}\n\nstderr:\n{p1.stderr}\n",
                encoding="utf-8",
            )
            print("  normalize failed")
            print(str(src))
            continue

        p2 = run([
            args.cc, "-O3", "-c", str(norm_c), "-o", str(norm_o)
        ])

        if p2.returncode != 0:
            fail += 1
            log_path = log_dir / f"{rel.as_posix().replace('/', '__')}.compile.log"
            log_path.parent.mkdir(parents=True, exist_ok=True)
            log_path.write_text(
                f"compile failed\ncmd: {' '.join(map(str, [args.cc, '-O3', '-c', norm_c, '-o', norm_o]))}\n\nstdout:\n{p2.stdout}\n\nstderr:\n{p2.stderr}\n",
                encoding="utf-8",
            )
            print("  compile failed")
            print(str(src))
            continue

        ok += 1

    summary = (
        f"total: {total}\n"
        f"ok: {ok}\n"
        f"fail: {fail}\n"
    )
    print("\n" + summary)
    (work_dir / "summary.txt").write_text(summary, encoding="utf-8")


if __name__ == "__main__":
    main()
