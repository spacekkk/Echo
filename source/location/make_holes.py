import difflib
from typing import List
import numpy as np
from itertools import groupby
from operator import itemgetter
from utils import *
from trusted_backtrans.evolutionary.llvm_keywords import *
from trusted_backtrans.evolutionary.utils import *
import re
from trusted_backtrans.backtrans_utils.code_utils import lexically_normalize_llvm_ir
import time
from numba import njit
import editdistance

def is_number(s):
    try:
        float(s)
        return True
    except ValueError:
        return False

def get_dist_and_holes(gt_ir, pred_ir):
    code_with_holes, gt_holes, pred_holes = make_code_with_holes(gt_ir, pred_ir)
    norm_edit_distance, exact_match = normalized_lexical_difference(gt_ir, pred_ir)
    return norm_edit_distance, code_with_holes, gt_holes, pred_holes

def normalized_lexical_difference(ground_truth, pred):
    normalized_predicted = lexically_normalize_llvm_ir(pred)
    normalized_ground_truth = lexically_normalize_llvm_ir(ground_truth)
    exact_match = normalized_predicted == normalized_ground_truth
    if exact_match:
        return 0.0, True

    def edit_distance(gt, out):
        return editdistance.distance(gt, out)

    min_edit_distance = math.inf
    gt = ground_truth
    max_len_out = -math.inf

    ed = edit_distance(normalized_ground_truth, out=normalized_predicted)
    if ed < min_edit_distance:
        min_edit_distance = ed
    if len(normalized_predicted) > max_len_out:
        max_len_out = len(normalized_predicted)
    try:
        normalized = min_edit_distance / max(len(gt), max_len_out)
    except ZeroDivisionError:
        normalized = 0.0
    return normalized, exact_match
@njit
def lcs_matrix(a, b):
    n = len(a)
    m = len(b)
    dp = np.zeros((n+1, m+1), dtype=np.int64)
    for i in range(n):
        for j in range(m):
            if a[i] == b[j]:
                dp[i+1, j+1] = dp[i, j] + 1
            else:
                dp[i+1, j+1] = np.maximum(dp[i][j+1], dp[i+1][j])
    return dp

def backtrack_lcs(dp, a, b):
    i, j = len(a), len(b)
    matches = []
    while i > 0 and j > 0:
        if a[i-1] == b[j-1]:
            matches.append((i-1, j-1))
            i -= 1
            j -= 1
        elif dp[i-1][j] >= dp[i][j-1]:
            i -= 1
        else:
            j -= 1
    return list(reversed(matches))


def split_by_newline(tokens):
    newline_indices = [i for i, t in enumerate(tokens) if t == '\n']
    if not newline_indices:
        return [tokens]
    parts = []
    # Head
    first_end = newline_indices[0] + 1
    parts.append(tokens[:first_end])
    # Body
    if len(newline_indices) > 1:
        middle_start = newline_indices[0] + 1
        middle_end = newline_indices[-1] + 1
        middle_part = tokens[middle_start:middle_end]
        if middle_part:
            parts.append(middle_part)
    # Tail
    last_part = tokens[newline_indices[-1] + 1:]
    if last_part:
        parts.append(last_part)
    return parts


def make_structured(code, gt_holes, pred_holes):
    new_gt_holes = {}
    new_pred_holes = {}
    for key in gt_holes:
        gt_vals = gt_holes[key]
        if len(gt_vals) == 0:
            type_ = 'un'
            new_key = key.replace("<mask-", "<mask-%s-"%type_)
            code = code.replace(key, new_key)
            new_gt_holes[new_key] = gt_vals
            new_pred_holes[new_key] = pred_holes[key]
            continue
        val = gt_vals[0]
        if len(gt_vals) > 1:
            # Unknown
            type_ = 'un'
        elif "%" in val:
            # Virtual number
            type_ = 'vn'
        elif is_number(val):
            # Number
            type_ = 'num'
        elif val in llvm_opcodes:
            type_ = 'op'
        elif val in llvm_data_types:
            type_ = 'type'
        elif val in llvm_instruction_modifiers:
            type_ = 'imod'
        elif val in llvm_predicate_icmp:
            type_ = 'icmppred'
        else:
            type_ = 'un'

        new_key = key.replace("<mask-", "<mask-%s-"%type_)
        code = code.replace(key, new_key)
        new_gt_holes[new_key] = gt_vals
        new_pred_holes[new_key] = pred_holes[key]
    return code, new_gt_holes, new_pred_holes

def split_gt_gap_with_newline(gt_gap, pred_gap, hole_idx):
    gt_text = ' '.join(gt_gap)
    if '\n' not in gt_text or len(pred_gap) > 0:
        return [(gt_gap, pred_gap)], hole_idx

    # Find last \n
    last_newline_idx = max(i for i, tok in enumerate(gt_gap) if tok == '\n')
    gt_first = gt_gap[:last_newline_idx + 1]
    gt_second = gt_gap[last_newline_idx + 1:]

    return [(gt_first, pred_gap), (gt_second, [])], hole_idx

def make_code_with_holes(gt_code, pred_code, structured = True):
    gt_tokens = re.split(r'( +|,|:|\n|\(|\))', normalize(gt_code))
    pred_tokens = re.split(r'( +|,|:|\n|\(|\))', normalize(pred_code))
    gt_tokens = [x for x in gt_tokens if x not in ['', ' ']]
    pred_tokens = [x for x in pred_tokens if x not in ['', ' ']]
    prefix = "mask-"
    if len(pred_tokens) == 0:
        hole = "mask-un-0"
        return hole, {hole:gt_tokens}, {hole:pred_tokens}

    dp = lcs_matrix(gt_tokens, pred_tokens)
    matches = backtrack_lcs(dp, gt_tokens, pred_tokens)
    matches.sort(key=lambda tup: (tup[0], tup[1]))

    code_with_holes_tokens = []
    gt_holes = {}
    pred_holes = {}

    hole_idx = 1
    last_gt = -1
    last_pred = -1
    # Iterate all matches
    for (g, p) in matches:
        gt_gap = gt_tokens[last_gt+1: g]
        pred_gap = pred_tokens[last_pred+1: p]
        splits, hole_idx = split_gt_gap_with_newline(gt_gap, pred_gap, hole_idx)
        for i, [gt_part, pred_part] in enumerate(splits):
            if not gt_part and not pred_part:
                continue
            hole_key = f"<mask-{hole_idx}>"
            if i == 1:
                code_with_holes_tokens.append("\n")
            code_with_holes_tokens.append(hole_key)
            gt_holes[hole_key] = gt_part
            pred_holes[hole_key] = pred_part
            hole_idx += 1
        code_with_holes_tokens.append(pred_tokens[p])
        last_gt = g
        last_pred = p
    # Tail
    gt_gap = gt_tokens[last_gt+1:]
    pred_gap = pred_tokens[last_pred+1:]
    splits, hole_idx = split_gt_gap_with_newline(gt_gap, pred_gap, hole_idx)
    for gt_part, pred_part in splits:
        if not gt_part and not pred_part:
            continue
        hole_key = f"<mask-{hole_idx}>"
        if i == 1:
            code_with_holes_tokens.append("\n")
        gt_holes[hole_key] = gt_part
        pred_holes[hole_key] = pred_part
        hole_idx += 1
    code_with_holes = normalize(' '.join(code_with_holes_tokens))
    
    if structured:
        code_with_holes, gt_holes, pred_holes = make_structured(code_with_holes, gt_holes, pred_holes)

    return  code_with_holes, gt_holes, pred_holes


if __name__ == "__main__":
    gt = """
define dso_local void @convol(i32 %0, i32 %1, float* nocapture readonly %2, float* nocapture readonly %3, float* nocapture %4) local_unnamed_addr {
%6 = sext i32 %1 to i64
%7 = sext i32 %0 to i64
br label %8
8: ; preds = %16, %5
%9 = phi i64 [ %18, %16 ], [ 0, %5 ]
%10 = icmp slt i64 %9, %7
br i1 %10, label %12, label %11
11: ; preds = %8
ret void
12: ; preds = %27, %8
%13 = phi i64 [ %34, %27 ], [ 0, %8 ]
%14 = phi float [ %33, %27 ], [ 0.000000e+00, %8 ]
%15 = icmp slt i64 %13, %6
br i1 %15, label %19, label %16
16: ; preds = %12
%17 = getelementptr inbounds float, float* %4, i64 %9
store float %14, float* %17, align 4
%18 = add nuw nsw i64 %9, 1
br label %8
19: ; preds = %12
%20 = sub nsw i64 %9, %13
%21 = icmp slt i64 %20, 0
br i1 %21, label %27, label %22
22: ; preds = %19
%23 = and i64 %20, 4294967295
%24 = getelementptr inbounds float, float* %2, i64 %23
%25 = load float, float* %24, align 4
%26 = fpext float %25 to double
br label %27
27: ; preds = %22, %19
%28 = phi double [ %26, %22 ], [ 0.000000e+00, %19 ]
%29 = fptrunc double %28 to float
%30 = getelementptr inbounds float, float* %3, i64 %13
%31 = load float, float* %30, align 4
%32 = fmul float %31, %29
%33 = fadd float %14, %32
%34 = add nuw nsw i64 %13, 1
br label %12
}
    """
    predict = """
%struct.struct0 = type { float }
define dso_local void @convol(i32 %0, i32 %1, %struct.struct0* nocapture readonly %2, float* nocapture readonly %3, float %4, float* nocapture %5) local_unnamed_addr {
%7 = sext i32 %1 to i64
%8 = sext i32 %0 to i64
br label %9
9: ; preds = %29, %6
%10 = phi i64 [ %31, %29 ], [ 0, %6 ]
%11 = icmp slt i64 %10, %8
br i1 %11, label %12, label %32
12: ; preds = %16, %9
%13 = phi i64 [ %28, %16 ], [ 0, %9 ]
%14 = phi float [ %22, %16 ], [ 0.000000e+00, %9 ]
%15 = icmp slt i64 %13, %7
br i1 %15, label %16, label %29
16: ; preds = %12
%17 = getelementptr inbounds %struct.struct0, %struct.struct0* %2, i64 %13, i32 0
%18 = load float, float* %17, align 4
%19 = trunc i64 %13 to i32
%20 = sitofp i32 %19 to double
%21 = fmul float %18, %4
%22 = fadd float %14, %21
%23 = fpext float %22 to double
%24 = getelementptr inbounds float, float* %3, i64 %13
%25 = load float, float* %24, align 4
%26 = fpext float %25 to double
%27 = fmul double %26, %23
%28 = add nuw nsw i64 %13, 1
br label %12
29: ; preds = %12
%30 = getelementptr inbounds float, float* %5, i64 %10
store float %14, float* %30, align 4
%31 = add nuw nsw i64 %10, 1
br label %9
32: ; preds = %9
ret void
}
    """
    gt = normalize(gt)
    predict = normalize(predict)
    code_with_holes,  gt_holes, pred_holes = make_code_with_holes(gt, predict)
    print(code_with_holes)
    print("GT --")
    print(gt_holes)
    print("Pred --")
    print(pred_holes)

