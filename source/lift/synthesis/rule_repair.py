import re
from trusted_backtrans.evolutionary.llvm_keywords import *
from trusted_backtrans.evolutionary.utils import *
from trusted_backtrans.evolutionary.make_holes import *
import random
from tqdm import tqdm
import time

class RuleBasedRepair:
    def __init__(self):
        self.n_per_round = 100

    def gen_arith_ir(self, line):
        # First analyze the line
        
        # Then randomly sample a suitable instruction
        op_cands = {'add', 'sub', 'mul', 'sdiv', 'udiv'}

    def sample_llvmir(self, holes, hole_key):
        line =  [line for line in holes.splitlines() if hole_key in line][0]
        # Analyze the line
        tokens = line.split(" ")
        un_holes = ["mask-un" in x for x in tokens]
        new_vals, new_line, old_line = None, None, None
        if un_holes > 1:
            # replace all the line with a random llvm ir
            old_line = line
            
        
        elif "define <mask" in line:
            new_vals = "dso_local"
        elif "define " in line and ") <mask" in line:
            new_vals = "local_unnamed_addr"
        elif ": <mask" in line:
            no = random.choice(list(range(10)))
            new_vals = "; preds = %d"%no
        return new_vals, new_line, old_line


    def mutate(self, code, holes, holes_map):
        if code == holes or len(holes_map) == 0:
            return code
        # Randomly select a hole
        hole_key = random.choice(list(holes_map.keys()))
        vals = holes_map[hole_key]
        if  '-un-' in hole_key:
            idxs = [i for i, v in enumerate(vals) if "%" in v]
            modes = ["rm", "sample", "sample"]
            if len(idxs) != 0:
                modes.append(["mu_vn"])
            mode = random.choice(modes)
            if mode == "rm":
                new_vals = ''
            elif mode == "mu_vn":
                idx = random.choice(idxs)
                rand_num = random.randint(0, 30)
                vals[idx] = f'%{rand_num}'
                new_vals = ' '.join(vals)
            elif mode == "sample":
                new_vals, new_line, old_line = self.sample_llvmir(holes, hole_key)

        elif '-vn-' in hole_key:
            rand_num = random.randint(0, 30)
            new_vals = f'%{rand_num}'
        elif '-num-' in hole_key:
            rand_num = random.randint(0, 10)
            new_vals = f'{rand_num}'
        elif '-op-' in hole_key:
            op = random.choice(llvm_opcodes)
            new_vals = f'{op}'
        elif '-type-' in hole_key:
            type_ = random.choice(llvm_data_types)
            new_vals = f'{type_}'
        elif '-imod-' in hole_key:
            imod = random.choice(llvm_instruction_modifiers)
            new_vals = f'{imod}'
        elif '-icmppred-' in hole_key:
            pred = random.choice(llvm_predicate_icmp)
            new_vals = f'{pred}'
        else:
            assert 0
        for key in holes_map:
            vals = holes_map[key]
            if key == hole_key and new_vals != None:
                vals = new_vals
            else:
                vals = ' '.join(vals)
            holes = holes.replace(key, vals)
        if new_line != None:
            assert old_line in holes
            holes.replace(old_line, new_line)
        return normalize(holes)


    def repair(self, gt_code, pred_code, rounds = 10):
        gt_code = normalize(gt_code)
        pred_code = normalize(pred_code)
        best_dist, best_holes, best_gt_label, best_pred_label = get_dist_and_holes(gt_code, pred_code)
        best_code = pred_code
        if best_dist == 0:
            return best_code, best_dist, best_holes, best_gt_label, best_pred_label
        solved = False
        for r in tqdm(range(rounds)):
            dists = []
            for i in range(self.n_per_round):
                pred_code = self.mutate(best_code, best_holes, best_pred_label)
                dist, exact_match = normalized_lexical_difference(gt_code, pred_code)
                dists.append(dist)
                if dist < best_dist:
                    holes, gt_label, pred_label = make_code_with_holes(gt_code, pred_code)
                    best_dist = dist
                    best_holes = holes
                    best_code = pred_code
                    best_gt_label = gt_label
                    best_pred_label = pred_label
                    if exact_match:
                      solved = True
                      break
            if solved:
                break
        print("## After Rule based repairing")
        print("GT--")
        print(gt_code)
        print("PRED--")
        print(best_code)
        print("HOLES--")
        print(best_holes)
        print("GT_LABEL--")
        print(best_gt_label)
        print("PRED_LABEL--")
        print(best_pred_label)
        print("DIST--")
        print(best_dist)
        return best_code, best_dist, best_holes, best_gt_label, best_pred_label

if __name__ == "__main__":
    code = """
define dso_local i32 @a_pow_n(i32 %0, i32 %1) local_unnamed_addr  {
  br label %3
3:                                                ; preds = %8, %2
  %4 = phi i32 [ 1, %2 ], [ %9, %8 ]
  %5 = phi i32 [ 0, %2 ], [ %10, %8 ]
  %6 = icmp slt i32 %5, %1
  br i1 %6, label %8, label %7
7:                                                ; preds = %3
  ret i32 %4
8:                                                ; preds = %3
  %9 = mul nsw i32 %4, %0
  %10 = add nuw nsw i32 %5, 1
  br label %3
}
    """
    pred = """
%struct.struct0 = type { i32 }
define dso_local i32 @a_pow_n(i32 %0, i32 %1, %struct.struct0* nocapture readnone %2) local_unnamed_addr {
br label %4
4: ; preds = %9, %3
%5 = phi i32 [ 1, %3 ], [ %11, %9 ]
%6 = phi i32 [ 0, %3 ], [ %12, %9 ]
%7 = icmp slt i32 %6, %1
br i1 %7, label %9, label %8
8: ; preds = %4
ret i32 %5
9: ; preds = %4
%10 = mul nsw i32 %6, %5
%11 = add nuw nsw i32 %6, 1
br label %4
}
    """
    repair = RuleBasedRepair()
    code, _, _, _, _ = repair.repair(code, pred)
