import os
import difflib


def gen_structural_repr(asm: str):
    lines = asm.split("\n")
    res = []
    for line in lines:
        line = line.lstrip()
        if ".LBB_" not in line and "ret" not in line:
            line = line.split(" ")[0]
        if ".rodata" in line:
            break
        res.append(line)
    return "\n".join(res)

def gen_diff(truth:str, wrong:str):
    res = "".join(difflib.unified_diff(
                 truth.splitlines(keepends=True),
                 wrong.splitlines(keepends=True),
                 fromfile="a.c",
                 tofile="b.c"
                ))
    return res


def get_asm_edits(gt_asm: str, pred_asm: str):
    pred_s_repr = gen_structural_repr(pred_asm)
    gt_s_repr = gen_structural_repr(gt_asm)
    struct_diff = gen_diff(pred_s_repr, gt_s_repr)
    if struct_diff == "":
        return gen_diff(gt_asm, pred_asm)
    return struct_diff
