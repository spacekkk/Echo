import argparse
from trusted_lift.decompile import Decompiler

def lift(args):
    decompiler = Decompiler()
    decompiler.set_task(args.name, args.bin)
    code, dist = decompiler.apply()
    with open(args.out, "w") as f:
        f.write(code)

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Lift assembly to C.")
    parser.add_argument("--bin", type = str, required = True)
    parser.add_argument("--name", type = str, required = True)
    parser.add_argument("--out", type = str, required = True)

    args = parser.parse_args()
    lift(args)


