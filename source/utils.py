from trusted_backtrans.backtrans_utils.metric_utils import SingleHypMetrics, Metrics
from glob import glob
import os
import json
import math

from trusted_backtrans.backtrans_utils.code_utils import Function, normalize_structs

import re

DATA_PATH = '../data/all_outputs_lift_copy/Forklift_Synth_x86_O3_Clang'
FORKLIFT_HF_PATH = 'jordiae/clang_opt3_ir_optz-ir_optz-2024-01-15-0959-e1bf-bc2b'

def normalize(s):
    match = re.search(r'define.*', s, flags=re.DOTALL)
    if match:
        s = match.group()
    s = re.sub(r'\n+', '\n', s)
    s = s.replace(" ( ", "(")
    s = s.replace(" : ", ": ")
    s = s.replace(" ,", ",")
    s = s.replace(" \n", "\n")
    s = s.replace(" )", ")")
    s = re.sub(r' +', ' ', s.replace('\t', ' '))
    if "}" not in s:
        s = s + "}"
    s = s.replace("}\n", "}")
    lines = s.splitlines(keepends=True)
    return ''.join(line.lstrip(' ') for line in lines)


def get_func_name(ground_truth_ir: str) -> str:
  match = re.search(r'define\s+\S+\s+\S+\s+@(\w+)\s*\(', ground_truth_ir)
  return match.group(1) if match else ""

def save_results(all_distances: dict):
  with open("distances.csv", "w") as f:
    for func, dists in all_distances.items():
      f.write(f"{func}")
      for i in range(len(dists)):
        f.write(f";{dists[i]}")
      f.write("\n")

def get_candidate_functions(results_path, filter_uncompilable=False):
    # Get functions that are a candidate to apply repair
    parsed_results, summary, config = read(results_path)
    candidates = []
    for f in parsed_results:
        if f.selected_hyp() and (f.selected_hyp().compiles or not filter_uncompilable) and not f.selected_hyp().io_correctness:
            candidates.append(Function(predicted_llvm_ir=f.selected_hyp().model_out, original_assembly=f.source,
                                       ground_truth_llvm_ir=normalize_structs(f.target)))

    return candidates, config

def read(path):
    try:
        name = glob(os.path.join(path, 'eval_results_*'))[0].split('eval_results_')[1].split('.')[0]
    except:
        print('Error reading', path)
        return None
    dirname = path
    with open(glob(os.path.join(dirname, 'eval_results_*'))[0], 'r') as f:
        results = json.load(f)
        parsed_results = []
        for res in results:
            res = res if not isinstance(res, str) else results[res]
            hyps = []
            for hyp in res['hyps_metrics']:
                hyps.append(SingleHypMetrics(**hyp))
            del res['hyps_metrics']
            metrics = Metrics(hyps_metrics=hyps, **res)
            # In the evaluation we discarded uncompilable functions from the original ground truth ExeBench
            if not (metrics.source and metrics.source.count('\n') > 3 and metrics.gcc_ok):
                continue
            parsed_results.append(metrics)
    with open(glob(os.path.join(dirname, 'eval_summary_*'))[0], 'r') as f:
        summary = json.load(f)
    with open(glob(os.path.join(dirname, 'new_eval_config*'))[0], 'r') as f:
        config = json.load(f)
    return parsed_results, summary, config

def fix_empty_holes(ir_with_holes, holes_list):
    res_holes_list = []
    for i, vals in enumerate(holes_list):
        if len(vals) != 0:
            res_holes_list.append(vals)
            continue
        mask = "<mask:%d>"%i
        ir_with_holes = ir_with_holes.replace(mask, "")
    return ir_with_holes, res_holes_list


