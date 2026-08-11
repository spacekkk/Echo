import re

from pdec.compiler import Compiler
from pdec.configs import Config
from pdec.utils import edit_dist, simplify_asm


CCODE_RE = re.compile(r"<Ccode>\s*(.*?)\s*</Ccode>", re.DOTALL)
def extract_answer(solution_str):
    """Extract the final C program from the last <Ccode>...</Ccode> block."""
    matches = list(CCODE_RE.finditer(solution_str))
    if not matches:
        return None

    code = matches[-1].group(1).strip()
    if not code:
        return None
    return code

def compute_score(solution_str, ground_truth, extra_info, **kwargs):
    old_distance = float(extra_info["distance"])
    code = extract_answer(solution_str)
    if code is None:
        return 0
    compiler = Compiler()
    config = Config()
    config.from_str(extra_info["config"])
    compiled_asm = compiler.apply(code, config)
    if compiled_asm is None:
        # Match edit_dist's failure distance without passing None through
        # simplify_asm, which expects a string.
        return 0
    new_distance = edit_dist(simplify_asm(compiled_asm), simplify_asm(ground_truth))
    return max(old_distance - new_distance, 0)


def compute_score_wrapper(data_source, solution_str, ground_truth, extra_info, **kwargs):
    return compute_score(solution_str, ground_truth, extra_info, **kwargs)
