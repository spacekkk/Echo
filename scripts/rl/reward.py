import re
import pickle
from pdec.compiler import Compiler
from pdec.utils import *
from pdec.configs import *


def compute_score(solution_str, ground_truth, extra_info, **kwargs):
    reward = 0
    try:
        cc = Compiler()
        config = Config()
        cfg_str = extra_info["config"]
        config.from_str(cfg_str)
        asm_bwd = cc.apply(solution_str, config)
        if asm_bwd != None:
            reward += 1
        if asm_bwd == ground_truth:
            reward += 1
    except Exception as ex:
        print(ex)
        reward = 0.0
    return reward


def compute_score_wrapper(data_source, solution_str, ground_truth, extra_info, **kwargs):
    return compute_score(solution_str, ground_truth, extra_info, **kwargs)
