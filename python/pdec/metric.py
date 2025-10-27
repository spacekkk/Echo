import os
import editdistance

def edit_dist(ground_truth, pred):
    ed = editdistance.eval(ground_truth, pred)
    normalized = ed / (max(len(ground_truth), len(pred)) + 1)
    return normalized
