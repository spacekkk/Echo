import re
import pickle
from pdec.compiler import Compiler
from pdec.utils import edit_dist
from pdec.configs import *


def compute_score(solution_str, gt_asm, extra_info, **kwargs):
    reward = 0
    try:
        config = Config()
        config.from_code(solution_str)
        cc = Compiler()
        asm_cfg = cc.apply(extra_info["c_code"], config)
        if asm_cfg == gt_asm:
            reward += 1
    
        gt_config = Config()
        gt_config.from_str(extra_info["config"])
        gt_cc = Compiler()
        asm = gt_cc.apply(solution_str, gt_config)
        if asm != None:
            reward += 1
        if asm == gt_asm:
            reward += 1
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
