import argparse
from trusted_lift.decompile import Decompiler

def lift(args):
    with open(args.asm, "r") as f:
        asm = f.read()
    decompiler = Decompiler()
    ir, _ = decompiler.decompile(asm)
    with open(args.ir, "w") as f:
        f.write(ir)

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Lift assembly to llvm ir.")
    parser.add_argument("--asm", type = str, required = True)
    parser.add_argument("--ir", type = str, default = "pred.ll")
    parser.add_argument("--opt", type = str, default = "Oz")
    parser.add_argument("--isa", type = str, default = "x86")

    args = parser.parse_args()

    lift(args)


