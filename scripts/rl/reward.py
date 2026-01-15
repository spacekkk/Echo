import re
import pickle
from pdec.compiler import Compiler
from pdec.metric import edit_dist
from pdec.configs import *


def compute_score(solution_str, ground_truth, extra_info, **kwargs):
    compiler_name, flags, strip = infer_cfg(solution_str)
    gt_cc, gt_flags, gt_strip = extra_info["cc"], extra_info["flags"], extra_info["strip"]
    reward = 0
    if gt_cc == compiler_name:
        reward += 1 / 3
    if gt_flags == flags:
        reward += 1 / 3
    if gt_strip == strip:
        reward += 1 / 3
    dist = 1
    try:
        compiler = name2compiler[gt_cc] 
        cc = Compiler(compiler = compiler, flags = gt_flags, strip = gt_strip)
        asm_bwd, error = cc.apply(solution_str)
        if asm_bwd != None:
            dist = edit_dist(asm_bwd, ground_truth)
        reward += 1 - dist 
        if dist == 0:
            reward += 1
    except Exception as ex:
        print(ex)
        reward = 0.0
    print(reward, dist, [(gt_cc, compiler_name), (gt_flags, flags), (gt_strip, strip)])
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
