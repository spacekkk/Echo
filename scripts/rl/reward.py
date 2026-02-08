import re
import pickle
from pdec.compiler import Compiler
from pdec.utils import edit_dist
from pdec.configs import *


def compute_score(solution_str, gt_asm, extra_info, **kwargs):
    try:
        config = Config()
        config.from_code(solution_str)
        cc = Compiler(compiler = config.get_compiler_bin(),
                      flags = config.get_flags(), strip = config.is_stripped())
        asm_cfg = cc.apply(extra_info["c_code"])
        if asm_cfg != None:
            reward = max(0.5 - edit_dist(gt_asm, asm_cfg), 0)
        else:
            reward = 0
    
        gt_config = Config()
        gt_config.from_str(extra_info["config"])
        gt_cc = Compiler(compiler = gt_config.get_compiler_bin(),
                      flags = gt_config.get_flags(), strip = gt_config.is_stripped())
        asm = gt_cc.apply(solution_str)
        if asm_cfg != None:
            reward += max(0.5 - edit_dist(gt_asm, asm), 0)
    except Exception as ex:
        print(ex)
        reward = 0
    return reward


def compute_score_wrapper(data_source, solution_str, ground_truth, extra_info, **kwargs):
    return compute_score(solution_str, ground_truth, extra_info, **kwargs)


if __name__ == '__main__':
    file = "../../benchmarks/decompile_bench_human_eval/train.parquet"
    import pyarrow.parquet as pq
    data = pq.read_table(file).to_pylist()
    
    sep = "============================================"
    print(data[0].keys())
    # correct
    gt = data[0]['reward_model']['ground_truth']
    example_ans = data[0]['extra_info']['code']
    reward = compute_score(example_ans, gt, data[0]['extra_info'])
    print(reward)
