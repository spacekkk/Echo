from dataclasses import dataclass
from typing import Optional, List


@dataclass
class SingleHypMetrics:
    edit_distance: float
    char_length_model: int
    exact_match: bool
    model_out: str
    non_null_pred: bool
    compiles: bool
    o_model_text_size: Optional[int] = None
    io_correctness: Optional[bool] = None
    n_tests_passed: Optional[int] = None


@dataclass
class AsmCodeFeatures:
    vector: Optional[str]
    has_globals: bool
    has_structs: bool
    has_aux_funcs: bool
    has_pointers: bool
    has_arrays: bool
    has_strings: bool
    has_float: bool
    n_args: int


@dataclass
class Metrics:
    fname: str
    pair: str
    gcc_ok: bool
    c_ref_cyclomatic: int
    c_ref_nloc: int
    c_ref_token_count: int
    c_ref_param_count: int
    c_ref_pointer_count: int
    c_ref_fan_in: int
    c_ref_fan_out: int
    c_ref_general_fan_out: int
    c_ref_char_len: int

    char_length_source: int
    char_length_target: int

    source: str
    target: str

    all_preds_null: bool  # model can't handle it, context window etc

    selected_hyp_idx: int
    hyps_metrics: List[SingleHypMetrics]

    gcc_ok: bool

    o0_ref_text_size: Optional[int] = None
    o1_ref_text_size: Optional[int] = None
    o2_ref_text_size: Optional[int] = None
    o3_ref_text_size: Optional[int] = None
    os_ref_text_size: Optional[int] = None

    n_tests: Optional[int] = None

    asm_code_features: Optional[AsmCodeFeatures] = None

    def selected_hyp(self):
        return self.hyps_metrics[self.selected_hyp_idx] if self.selected_hyp_idx is not None else None
