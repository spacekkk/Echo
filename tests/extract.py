import re
import subprocess, tempfile, json
from pathlib import Path
from tqdm import tqdm

def normalize_ir(ir: str):
    filtered_ir = []
    for line in ir.split("\n"):
        if line.startswith(';'):
            continue
        if line.startswith('source_filename') or\
            line.startswith('target datalayout') or\
            line.startswith('target triple'):
            continue
        if line.startswith('attributes'):
            continue
        filtered_ir.append(line)
    filtered_ir = '\n'.join(filtered_ir)
    res = re.sub(r'#\S+', '', filtered_ir)
    return res

def compile_c(c_path: Path):
    record = {"c_path": str(c_path)}
    with tempfile.TemporaryDirectory() as tmp:
        asm_path = Path(tmp) / "out.s"
        ir_path = Path(tmp) / "out.ll"

        # 生成 asm
        r1 = subprocess.run(
            ["clang", "-fno-verbose-asm", "-S", "-O3", str(c_path), "-o", str(asm_path)],
            capture_output=True, text=True
        )
        assert r1.returncode == 0
        record["asm"] = normalize_ir(asm_path.read_text())

        # 生成 ir
        r2 = subprocess.run(
            ["clang", "-S", "-Oz", "-emit-llvm", str(c_path), "-o", str(ir_path)],
            capture_output=True, text=True
        )
        assert r2.returncode == 0
        record["ir"] = normalize_ir(ir_path.read_text())
    return record

def main():
    root = Path("synthesis_eval/examples")
    results = [compile_c(c) for c in tqdm(root.rglob("*.c"))]
    with open("data.json", "w", encoding="utf-8") as f:
        json.dump(results, f, ensure_ascii=False, indent=2)

if __name__ == "__main__":
    main()

