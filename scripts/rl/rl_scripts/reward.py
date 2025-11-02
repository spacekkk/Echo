import re
import pickle
from pdec.compiler import Compiler
from pdec.metric import edit_dist


def compute_score(solution_str, ground_truth, extra_info, **kwargs):
    c = extra_info['c']
    flags = extra_info['flags']
    compiler = Compiler(compiler = c, flags = flags)

    asm_bwd, error = compiler.apply(solution_str)
    if not asm_bwd:
        reward = 0.0
        print("Evaluated compile error: ", error)
    else:
        reward = 1 - edit_dist(asm_bwd, ground_truth)
        print("Evaluated Reward: ", reward)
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
