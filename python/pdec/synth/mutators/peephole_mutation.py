import math
import random
import re

from clang import cindex


class PeepholeMutation:
    def __init__(self, synthesizer):
        self.synth = synthesizer
        self.peephole_rules = []
        self._register_peephole_rules()

    def _text(self, src, node):
        return src[node.extent.start.offset:node.extent.end.offset]

    def _replace(self, src, node, new_text):
        s = node.extent.start.offset
        e = node.extent.end.offset
        return src[:s] + new_text + src[e:]

    def _children(self, node):
        return [c for c in node.get_children() if self.synth.in_main_file(c)]

    def _collect_nodes(self, root, pred):
        out = []

        def visit(node):
            if pred(node):
                out.append(node)
            for child in node.get_children():
                visit(child)

        visit(root)
        return out

    def _binary_info(self, src, node):
        if node.kind != cindex.CursorKind.BINARY_OPERATOR:
            return None

        children = self._children(node)
        if len(children) != 2:
            return None

        lhs, rhs = children
        mid = src[lhs.extent.end.offset:rhs.extent.start.offset]

        m = re.search(
            r"<<=|>>=|\+=|-=|\*=|/=|%=|&=|\|=|\^=|<<|>>|\|\||&&|==|!=|<=|>=|=|<|>|\+|-|\*|/|%|&|\||\^",
            mid,
        )
        if not m:
            return None

        return {
            "node": node,
            "lhs": lhs,
            "rhs": rhs,
            "op": m.group(0),
            "lhs_text": self._text(src, lhs).strip(),
            "rhs_text": self._text(src, rhs).strip(),
            "node_start": node.extent.start.offset,
            "node_end": node.extent.end.offset,
            "lhs_start": lhs.extent.start.offset,
            "lhs_end": lhs.extent.end.offset,
            "rhs_start": rhs.extent.start.offset,
            "rhs_end": rhs.extent.end.offset,
        }

    def _binary_nodes(self, tu):
        return self._collect_nodes(
            tu.cursor,
            lambda node: (
                self.synth.in_main_file(node)
                and node.kind == cindex.CursorKind.BINARY_OPERATOR
            ),
        )

    def _parse_int_literal(self, text):
        text = text.strip()

        while text.startswith("(") and text.endswith(")"):
            inner = text[1:-1].strip()
            if not inner:
                break
            text = inner

        m = re.match(r"^([+-]?)(0[xX][0-9A-Fa-f]+|\d+)([uUlL]*)$", text)
        if not m:
            return None

        sign, body, suffix = m.groups()

        try:
            base = 16 if body.lower().startswith("0x") else 10
            value = int(body, base)
            if sign == "-":
                value = -value
        except Exception:
            return None

        return {
            "value": value,
            "suffix": suffix,
            "base": base,
            "raw": text,
        }

    def _format_int_literal(self, value, prefer_hex=False, suffix=""):
        if prefer_hex:
            if value < 0:
                return "-0x%x%s" % (-value, suffix)
            return "0x%x%s" % (value, suffix)
        return f"{value}{suffix}"

    def _is_power_of_two(self, value):
        return isinstance(value, int) and value > 0 and (value & (value - 1)) == 0

    def _log2_int(self, value):
        if not self._is_power_of_two(value):
            return None
        return int(math.log2(value))

    def _same_text(self, a, b):
        return re.sub(r"\s+", "", a.strip()) == re.sub(r"\s+", "", b.strip())

    def _is_simple_lvalue_text(self, text):
        text = text.strip()

        if re.match(r"^[A-Za-z_]\w*$", text):
            return True

        if "->" in text or "." in text:
            return True

        if re.match(r"^[A-Za-z_]\w*(\s*\[[^\]]+\])+$", text):
            return True

        if re.match(r"^\*\s*[A-Za-z_]\w*$", text):
            return True

        return False

    def _is_call_text(self, text):
        text = text.strip()
        return re.match(r"^[A-Za-z_]\w*\s*\(.*\)$", text) is not None

    def _register_peephole_rules(self):
        self.peephole_rules.append({
            "name": "mask_power2_to_shift_mask",
            "collect": self._collect_mask_power2_to_shift_mask,
            "apply": self._apply_replace_node,
        })

        self.peephole_rules.append({
            "name": "shift_mask_to_direct_mask",
            "collect": self._collect_shift_mask_to_direct_mask,
            "apply": self._apply_replace_node,
        })

        self.peephole_rules.append({
            "name": "shift_mask_to_mask_shift",
            "collect": self._collect_shift_mask_to_mask_shift,
            "apply": self._apply_replace_node,
        })

        self.peephole_rules.append({
            "name": "assignment_to_compound_bitwise",
            "collect": self._collect_assignment_to_compound_bitwise,
            "apply": self._apply_replace_node,
        })

        self.peephole_rules.append({
            "name": "compound_to_assignment_bitwise",
            "collect": self._collect_compound_to_assignment_bitwise,
            "apply": self._apply_replace_node,
        })

        self.peephole_rules.append({
            "name": "add_zero_around_call_rhs",
            "collect": self._collect_add_zero_around_call_rhs,
            "apply": self._apply_replace_node,
        })

        self.peephole_rules.append({
            "name": "remove_zero_addition",
            "collect": self._collect_remove_zero_addition,
            "apply": self._apply_replace_node,
        })

    def _collect_mask_power2_to_shift_mask(self, src, tu):
        # x & C, where C is a power-of-two mask
        # =>
        # ((x >> k) & 0x1)
        #
        # This often changes bit-test codegen and operand width choices.
        candidates = []

        for node in self._binary_nodes(tu):
            info = self._binary_info(src, node)
            if info is None or info["op"] != "&":
                continue

            lhs_const = self._parse_int_literal(info["lhs_text"])
            rhs_const = self._parse_int_literal(info["rhs_text"])

            if rhs_const is not None and self._is_power_of_two(rhs_const["value"]):
                x = info["lhs_text"]
                c = rhs_const["value"]
                suffix = rhs_const["suffix"]
            elif lhs_const is not None and self._is_power_of_two(lhs_const["value"]):
                x = info["rhs_text"]
                c = lhs_const["value"]
                suffix = lhs_const["suffix"]
            else:
                continue

            k = self._log2_int(c)
            if k is None:
                continue

            new_text = f"(({x}) >> {k}) & 0x1{suffix}"
            candidates.append({
                "node": node,
                "new_text": new_text,
            })

        return candidates

    def _collect_shift_mask_to_direct_mask(self, src, tu):
        # (x >> k) & m
        # =>
        # x & (m << k)
        #
        # For m == 1, this directly converts shift-bit-test to direct bit-test.
        candidates = []

        for node in self._binary_nodes(tu):
            info = self._binary_info(src, node)
            if info is None or info["op"] != "&":
                continue

            # (x >> k) & m
            lhs_info = self._binary_info(src, info["lhs"])
            rhs_const = self._parse_int_literal(info["rhs_text"])

            if lhs_info is not None and lhs_info["op"] == ">>" and rhs_const is not None:
                shift_const = self._parse_int_literal(lhs_info["rhs_text"])
                if shift_const is None:
                    continue

                k = shift_const["value"]
                m = rhs_const["value"]
                if k < 0 or m < 0:
                    continue

                mask = m << k
                prefer_hex = rhs_const["base"] == 16 or mask >= 16
                mask_text = self._format_int_literal(
                    mask,
                    prefer_hex=prefer_hex,
                    suffix=rhs_const["suffix"],
                )

                x = lhs_info["lhs_text"]
                new_text = f"({x}) & {mask_text}"
                candidates.append({
                    "node": node,
                    "new_text": new_text,
                })

            # m & (x >> k)
            rhs_info = self._binary_info(src, info["rhs"])
            lhs_const = self._parse_int_literal(info["lhs_text"])

            if rhs_info is not None and rhs_info["op"] == ">>" and lhs_const is not None:
                shift_const = self._parse_int_literal(rhs_info["rhs_text"])
                if shift_const is None:
                    continue

                k = shift_const["value"]
                m = lhs_const["value"]
                if k < 0 or m < 0:
                    continue

                mask = m << k
                prefer_hex = lhs_const["base"] == 16 or mask >= 16
                mask_text = self._format_int_literal(
                    mask,
                    prefer_hex=prefer_hex,
                    suffix=lhs_const["suffix"],
                )

                x = rhs_info["lhs_text"]
                new_text = f"({x}) & {mask_text}"
                candidates.append({
                    "node": node,
                    "new_text": new_text,
                })

        return candidates

    def _collect_shift_mask_to_mask_shift(self, src, tu):
        # (x >> k) & m
        # =>
        # ((x & (m << k)) >> k)
        #
        # This keeps the extracted value scale while changing instruction shape.
        candidates = []

        for node in self._binary_nodes(tu):
            info = self._binary_info(src, node)
            if info is None or info["op"] != "&":
                continue

            lhs_info = self._binary_info(src, info["lhs"])
            rhs_const = self._parse_int_literal(info["rhs_text"])

            if lhs_info is not None and lhs_info["op"] == ">>" and rhs_const is not None:
                shift_const = self._parse_int_literal(lhs_info["rhs_text"])
                if shift_const is None:
                    continue

                k = shift_const["value"]
                m = rhs_const["value"]

                if k < 0 or m < 0:
                    continue

                mask = m << k
                prefer_hex = rhs_const["base"] == 16 or mask >= 16
                mask_text = self._format_int_literal(
                    mask,
                    prefer_hex=prefer_hex,
                    suffix=rhs_const["suffix"],
                )

                x = lhs_info["lhs_text"]
                new_text = f"(({x}) & {mask_text}) >> {k}"
                candidates.append({
                    "node": node,
                    "new_text": new_text,
                })

        return candidates

    def _collect_assignment_to_compound_bitwise(self, src, tu):
        # x = x & y  =>  x &= y
        # x = x | y  =>  x |= y
        # x = x ^ y  =>  x ^= y
        # x = x << y =>  x <<= y
        # x = x >> y =>  x >>= y
        #
        # This can affect loads/stores and register allocation.
        candidates = []

        compound_ops = {
            "&": "&=",
            "|": "|=",
            "^": "^=",
            "<<": "<<=",
            ">>": ">>=",
        }

        for node in self._binary_nodes(tu):
            outer = self._binary_info(src, node)
            if outer is None or outer["op"] != "=":
                continue

            lhs_text = outer["lhs_text"]
            if not self._is_simple_lvalue_text(lhs_text):
                continue

            inner = self._binary_info(src, outer["rhs"])
            if inner is None or inner["op"] not in compound_ops:
                continue

            if self._same_text(lhs_text, inner["lhs_text"]):
                new_text = f"{lhs_text} {compound_ops[inner['op']]} {inner['rhs_text']}"
                candidates.append({
                    "node": node,
                    "new_text": new_text,
                })

            elif self._same_text(lhs_text, inner["rhs_text"]) and inner["op"] in {"&", "|", "^"}:
                new_text = f"{lhs_text} {compound_ops[inner['op']]} {inner['lhs_text']}"
                candidates.append({
                    "node": node,
                    "new_text": new_text,
                })

        return candidates

    def _collect_compound_to_assignment_bitwise(self, src, tu):
        # x &= y  =>  x = x & y
        # x |= y  =>  x = x | y
        # x ^= y  =>  x = x ^ y
        # x <<= y =>  x = x << y
        # x >>= y =>  x = x >> y
        #
        # This can affect whether compiler keeps memory update compact.
        candidates = []

        normal_ops = {
            "&=": "&",
            "|=": "|",
            "^=": "^",
            "<<=": "<<",
            ">>=": ">>",
        }

        for node in self._binary_nodes(tu):
            info = self._binary_info(src, node)
            if info is None or info["op"] not in normal_ops:
                continue

            lhs = info["lhs_text"]
            rhs = info["rhs_text"]

            if not self._is_simple_lvalue_text(lhs):
                continue

            op = normal_ops[info["op"]]
            new_text = f"{lhs} = {lhs} {op} ({rhs})"

            candidates.append({
                "node": node,
                "new_text": new_text,
            })

        return candidates

    def _collect_add_zero_around_call_rhs(self, src, tu):
        # x = f(...)
        # =>
        # x = 0x0000 + f(...)
        #
        # x += f(...)
        # =>
        # x += 0x0000 + f(...)
        #
        # This looks silly, but can change promotion and expression shape.
        # It also appears in real decompiler/truth pairs.
        candidates = []

        for node in self._binary_nodes(tu):
            info = self._binary_info(src, node)
            if info is None or info["op"] not in {"=", "+="}:
                continue

            rhs = info["rhs_text"].strip()

            if not self._is_call_text(rhs):
                continue

            if rhs.startswith("0x0000 +") or rhs.startswith("0 +"):
                continue

            new_text = f"{info['lhs_text']} {info['op']} 0x0000 + {rhs}"

            candidates.append({
                "node": node,
                "new_text": new_text,
            })

        return candidates

    def _collect_remove_zero_addition(self, src, tu):
        # 0 + x       => x
        # 0x0000 + x  => x
        #
        # Only remove when this is a local binary '+' expression.
        candidates = []

        zero_literals = {"0", "0x0", "0x00", "0x0000", "0U", "0L", "0UL"}

        for node in self._binary_nodes(tu):
            info = self._binary_info(src, node)
            if info is None or info["op"] != "+":
                continue

            lhs = info["lhs_text"].strip()
            rhs = info["rhs_text"].strip()

            if lhs in zero_literals:
                candidates.append({
                    "node": node,
                    "new_text": rhs,
                })

            elif rhs in zero_literals:
                candidates.append({
                    "node": node,
                    "new_text": lhs,
                })

        return candidates

    def _apply_replace_node(self, src, cand):
        node = cand["node"]
        new_text = cand["new_text"]
        return self._replace(src, node, new_text)

    def apply(self, code, max_tries=30):
        s = self.synth
        tu = s.parse(code)
        s.parse_cache[code] = tu

        src = code
        candidates = []

        for rule in self.peephole_rules:
            try:
                for cand in rule["collect"](src, tu):
                    candidates.append((rule, cand))
            except Exception:
                pass

        def apply_candidate(item):
            rule, cand = item

            try:
                return rule["apply"](src, cand)
            except Exception:
                return None

        return s._try_candidates(code, candidates, apply_candidate, max_tries)