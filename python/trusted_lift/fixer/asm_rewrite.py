import re
from targets.x86 import X86Model
from utils import edit_dist

class ASMRewriter:
    def __init__(self, arch: str):
        assert arch in ["x86"]
        if arch == "x86":
            self.reg_classes = X86Model().register_classes
    
    def fix_reg_names(self, asm, pred_asm):
        best_dist = edit_dist(asm, pred_asm)
        if best_dist == 0:
            return pred_asm, 0
        best_asm = pred_asm
        for reg_class in self.reg_classes:
            skip = True
            for reg_name in reg_class:
                pattern = fr"%{reg_name}(?!\d)"
                if re.search(pattern, asm):
                    skip = False
                    break
            if skip:
                continue

            n_reg = len(reg_class)
            temp_token = "%temp4rewrite"
            changed = True
            while changed:
                changed = False
                for i in range(n_reg):
                    pattern1 = fr"%{reg_class[i]}(?!\d)"
                    reg1_token = "%" + reg_class[i]
                    for j in range(i + 1, n_reg):
                        pattern2 = fr"%{reg_class[j]}(?!\d)"
                        reg2_token = "%" + reg_class[j]
                        pred_asm_bak = pred_asm
                        pred_asm = re.sub(pattern1, temp_token, pred_asm)
                        pred_asm = re.sub(pattern2, reg1_token, pred_asm)
                        pred_asm = re.sub(temp_token, reg2_token, pred_asm)
                        cur_dist = edit_dist(asm, pred_asm)
                        if cur_dist < best_dist:
                            best_dist = cur_dist
                            best_asm = pred_asm
                            changed = True
                        pred_asm = pred_asm_bak
                pred_asm = best_asm
        return best_asm, best_dist



