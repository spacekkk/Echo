import re
import pickle
from pdec.compiler import Compiler
from pdec.metric import edit_dist
from pdec.utils import infer_cfg


def compute_score(solution_str, ground_truth, extra_info, **kwargs):
    compler, flags = infer_cfg(ground_truth)
    try:
        cc = Compiler(compiler = c, flags = flags)
        asm_bwd, error = cc.apply(solution_str)
        if not asm_bwd:
            reward = 0.0
        else:
            reward = 1 - edit_dist(asm_bwd, ground_truth)
    except:
        reward = 0.0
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
