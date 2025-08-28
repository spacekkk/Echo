from rules import *
from utils import *
from tqdm import tqdm
from call_llm import sample_pop
from rules.rule_repair import RuleBasedRepair
import time

if __name__ == "__main__":
    rounds = 5
    candidate_functions, config = get_candidate_functions(results_path=DATA_PATH)
    total_repaired = 0
    all_distances = {}
    base = 3
    rule_repair = RuleBasedRepair()
    st = time.time()
    for no, candidate in enumerate(candidate_functions[base:base+1]):
        print("|------------- Func %d -------------|"%no)
        original_asm = candidate.original_assembly
        gt_code = normalize(candidate.ground_truth_llvm_ir)
        pred_code = candidate.predicted_llvm_ir
        print(gt_code)
        print(pred_code)
        assert 0
        func = get_func_name(gt_code)
        min_distances = []
        
        dist, exact_match = normalized_lexical_difference(gt_code, pred_code)
        min_distances.append(dist)

        # First, peform 1000 trials of rule-based repairing 
        best_code, best_dist, best_holes, tgt_label, pred_label = rule_repair.repair(gt_code, pred_code, rounds=40)

        if best_dist == 0:
            print("Program successfully repaired!")
            total_repaired += 1
            min_distances += [0.0] * (rounds - len(min_distances) + 1)
            all_distances[func] = min_distances
            continue
        # Then, solve it using LLM and rules 
        solved = False
        for i in range(rounds):
            # Try solve it using LLM
            codes = sample_pop([best_code, best_holes, original_asm])
            dists = []
            for pred_code in codes:
                pred_code = normalize(pred_code)
                dist, exact_match = normalized_lexical_difference(gt_code, pred_code)
                dists.append(dist)
                if dist < best_dist:
                    holes, gt_label, pred_label = make_code_with_holes(gt_code, pred_code)
                    best_dist = dist
                    best_holes = holes
                    best_code = pred_code
                    best_gt_label = gt_label
                    best_pred_label = pred_label
                    if best_dist == 0:
                      solved = True
                      break
            print(dists)
            if solved:
                total_repaired += 1
                print("Program successfully repaired!")
                break
            # Repair by rules for 1000 trials
            best_code, best_dist, best_holes, best_tgt_label, best_pred_label = rule_repair.repair(gt_code, best_code, rounds = 40)
            min_distances.append(best_dist)
            if best_dist == 0:
                total_repaired += 1
                print("Program successfully repaired!")
                break
        if len(min_distances) < rounds + 1:
            min_distances += [0.0] * (rounds - len(min_distances) + 1)
        all_distances[func] = min_distances
    save_results(all_distances)
    print("Total repaired by GPT-4:", total_repaired, "/", len(candidate_functions))
    print("Time : ", time.time() - st)

