import argparse
from trusted_lift.decompile import Decompiler

def lift(args):
    decompiler = Decompiler()
    decompiler.setup_task(args.name, args.bin)
    decompiler.apply()

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Lift assembly to llvm ir.")
    parser.add_argument("--bin", type = str, required = True)
    parser.add_argument("--name", type = str, required = True)

    args = parser.parse_args()
    lift(args)


