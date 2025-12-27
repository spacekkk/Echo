import re
import pickle
from pdec.compiler import Compiler
from pdec.metric import edit_dist


def compute_score(solution_str, ground_truth, extra_info, **kwargs):
    compiler = Compiler(compiler = extra_info["compiler"], flags = extra_info["flags"])

    asm_bwd, error = compiler.apply(solution_str)
    if not asm_bwd:
        reward = 0.0
    else:
        reward = 1 - edit_dist(asm_bwd, ground_truth)
    return reward


def compute_score_wrapper(data_source, solution_str, ground_truth, extra_info, **kwargs):
    return compute_score(solution_str, ground_truth, extra_info, **kwargs)
