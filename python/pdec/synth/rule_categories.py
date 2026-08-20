"""Stable, extensible taxonomy for source-rewrite rules."""

from enum import Enum


class RuleCategory(str, Enum):
    CONTROL_FLOW = "control_flow"
    LOOP = "loop"
    EXPRESSION = "expression"
    TYPE = "type"
    CONSTANT = "constant"
    DATA_FLOW = "data_flow"
    TARGET_SHAPE = "target_shape"


_CONTROL_FLOW = {
    "invert_if_else", "if_returns_to_ternary",
    "if_assignments_to_ternary", "return_ternary_to_if",
    "merge_or_if", "merge_nested_if", "split_and_if", "split_or_if",
    "merge_sequential_terminators", "hoist_common_branch_suffix",
    "hoist_one_common_branch_suffix", "flatten_terminal_else",
    "guard_returns_to_ternary", "invert_void_terminal_guard",
    "invert_terminal_guard",
}


def classify_rule(rule):
    """Classify a rule by transformation intent, independent of its module."""
    if rule.startswith("target_"):
        return RuleCategory.TARGET_SHAPE
    if rule.startswith("random_integer_"):
        return RuleCategory.CONSTANT
    if rule.startswith("random_type_"):
        return RuleCategory.TYPE
    if rule.startswith("random_restore_"):
        return RuleCategory.DATA_FLOW
    if "loop" in rule or rule.startswith(("while_", "for_")) or rule in {
        "invert_terminal_break_guard", "invert_terminal_continue_guard",
    }:
        return RuleCategory.LOOP
    if rule in _CONTROL_FLOW or rule == "random_negate_condition":
        return RuleCategory.CONTROL_FLOW
    return RuleCategory.EXPRESSION


def qualify_rule(rule):
    """Attach category metadata to the persisted, human-readable rule name."""
    return f"{classify_rule(rule).value}/{rule}"
