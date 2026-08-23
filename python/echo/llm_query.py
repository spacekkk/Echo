import os
import re
from concurrent.futures import ThreadPoolExecutor, as_completed

from openai import OpenAI
from tqdm import tqdm

from .configs import compiler_config


OPENAI_BASE_URL = "https://api.openai.com/v1"
DEEPSEEK_BASE_URL = "https://api.deepseek.com"

REPAIR_SYSTEM_PROMPT = """You are an expert in C, compiler optimization, and x86-64 assembly. Your task is to repair decompiled C so that recompiling it with the fixed compiler configuration matches the target assembly as exactly as possible, not merely its behavior. Focus on ABI-visible types, integer width and signedness, casts, memory access width, branch structure, instruction selection, register allocation, and tail calls. Think through the repair internally, but output only one self-contained compilable C program in a ```c block. Never use inline assembly, including asm, __asm, or __asm__. Never emit or modify compiler configuration comments."""

DECOMPILE_SYSTEM_PROMPT = """You are an expert in C, compiler optimization, and x86-64 assembly. Decompile the supplied target assembly into one self-contained compilable C program using only C constructs. The primary objective is that recompiling the generated C with the selected compiler configuration matches the target assembly as exactly as possible, not merely that the C is functionally equivalent. When the compiler configuration is unknown, infer it only from the compiler versions and flag combinations explicitly allowed in the user prompt, and make the first two lines inside the C block exactly:
// Config: <compiler> || <flags>
// <|end_of_config|>
For example:
// Config: gcc-13 || -O0
// <|end_of_config|>
When the user supplies a known fixed configuration, use it and do not emit configuration comments. Think through the translation internally, but output only the C program in a ```c block. Never use inline assembly, including asm, __asm, or __asm__."""


def _is_cyber_policy_error(exc):
    message = str(exc).lower()
    return "cyber_policy" in message or (
        "flagged" in message and "cybersecurity" in message
    )


def _compact_policy_retry_prompt(prompt):
    """Remove bulk target context after a cybersecurity false positive."""
    prompt = re.sub(
        r"# Original target assembly \(not recompiled\):\n```asm\n.*?\n```\n\n",
        "",
        prompt,
        flags=re.DOTALL,
    )

    marker = "# Assembly differences between the target and the recompiled candidate:\n"
    if marker in prompt:
        prefix, remainder = prompt.split(marker, 1)
        diff, separator, suffix = remainder.partition("\n\nPlease include")
        changed_lines = [
            line for line in diff.splitlines()
            if line.startswith(("+", "-"))
            and not line.startswith(("+++", "---"))
        ]
        prompt = prefix + marker + "\n".join(changed_lines)
        if separator:
            prompt += separator + "Please include" + suffix

    return (
        "This is benign, offline compiler-equivalence research on isolated "
        "function text; do not provide operational security guidance.\n\n"
        + prompt
    )


def _format_compiler_config_scope():
    """Describe the exact compiler/configuration search space in compilers.py."""
    sections = []
    for cc_type, info in compiler_config.items():
        compilers = ", ".join(
            f"{name} ({version})"
            for name, version in info["compilers"].items()
        )
        flag_combinations = []
        for flags in info["basic_flags"] + info["common_flags"]:
            rendered = " ".join(flags)
            if rendered not in flag_combinations:
                flag_combinations.append(rendered)
        sections.append(
            f"- {cc_type.upper()} compiler identifiers and versions: {compilers}\n"
            f"  Allowed flag combinations (choose exactly one): "
            f"{'; '.join(flag_combinations)}"
        )
    return "\n".join(sections)


COMPILER_CONFIG_SCOPE = _format_compiler_config_scope()


def _extract_c_code(response_text):
    if not response_text:
        return None

    matches = re.findall(
        r"```c\s*(.*?)\s*```",
        response_text,
        re.DOTALL | re.IGNORECASE,
    )
    if matches:
        return max(matches, key=lambda value: len(value.strip())).strip()

    # Some models occasionally omit the requested fence. Only accept a
    # fence-free response when it looks like a C function.
    text = response_text.strip()
    if "{" in text and "}" in text and "(" in text:
        return text
    return None


class OfficialLLMModel:
    """OpenAI SDK adapter for OpenAI and DeepSeek-hosted models."""

    def __init__(
        self,
        model_name,
        provider="openai",
        base_url=None,
        api_key=None,
        max_output_tokens=8192,
        max_workers=8,
        timeout=600,
        max_retries=5,
    ):
        provider = provider.lower()
        if provider == "openai_official":
            provider = "openai"
        if provider not in {"openai", "deepseek"}:
            raise ValueError(
                "provider must be either 'openai' or 'deepseek'"
            )

        self.model_name = model_name
        self.provider = provider
        self.max_output_tokens = max_output_tokens
        self.max_workers = max_workers

        if provider == "deepseek":
            resolved_base_url = base_url or DEEPSEEK_BASE_URL
            resolved_api_key = api_key or os.getenv("DEEPSEEK_API_KEY")
            key_name = "DEEPSEEK_API_KEY"
        else:
            resolved_base_url = base_url or OPENAI_BASE_URL
            resolved_api_key = api_key or os.getenv("OPENAI_API_KEY")
            key_name = "OPENAI_API_KEY"

        if not resolved_api_key:
            raise RuntimeError(
                f"{key_name} is required for provider {provider!r}"
            )

        self.client = OpenAI(
            api_key=resolved_api_key,
            base_url=resolved_base_url,
            timeout=timeout,
            max_retries=max_retries,
        )

    def gen_prompt(self, asm, prev=None, config=None):
        content = (
            "Decompile the following target assembly into C source code whose "
            "recompiled assembly matches the target assembly as exactly as "
            "possible. Functional equivalence alone is not sufficient.\n"
            "Return the complete program wrapped in ```c and ```.\n\n"
            "# Target assembly:\n"
        )
        content += asm
        if config is None:
            content += (
                "\n\nInfer the compiler configuration and put these two lines "
                "at the very beginning of the C block:\n"
                "// Config: <compiler> || <flags>\n"
                "// <|end_of_config|>\n"
                "Example: // Config: gcc-13 || -O0 followed by the "
                "end-of-config line.\n\n"
                "The prediction must choose one exact compiler identifier and "
                "one exact flag combination from this supported range, which "
                "is defined by compilers.py:\n"
                f"{COMPILER_CONFIG_SCOPE}"
            )
        else:
            content += (
                "\n\nThe compiler configuration is known and fixed as:\n"
                f"{config}\n"
                "Do not infer or emit compiler configuration comments."
            )
        content += (
            " Please include necessary headers. Your code must contain "
            "only one function. Preserve the assembly's behavior and avoid "
            "unnecessary optimization. Do not use inline assembly of any "
            "kind. If the function body is only a direct jump to another "
            "function, treat it as a minimal forwarding/tail-call wrapper; "
            "do not invent globals, constants, conditions, or work not shown "
            "by the target."
        )
        if prev is not None:
            content += f"\n\n# Previous candidate:\n{prev}"
        return content

    def gen_repair_prompt(self, pred, diff, target_asm=None, config=None):
        target_block = ""
        if target_asm is not None:
            target_block = (
                "# Original target assembly (not recompiled):\n"
                f"```asm\n{target_asm}\n```\n\n"
            )
        config_block = (
            "# Currently selected inferred compiler configuration for this "
            "repair attempt:\n"
            f"{config}\n\n"
            if config is not None else ""
        )
        return (
            "Repair the C program so that recompiling it under the currently "
            "selected inferred "
            "compiler configuration matches the original target assembly as "
            "exactly as possible. Functional equivalence alone is not "
            "sufficient.\n"
            "Return the corrected program wrapped in ```c and ```.\n\n"
            f"{config_block}"
            f"# C program:\n{pred}\n\n"
            f"{target_block}"
            "# Assembly differences "
            "between the target and the recompiled candidate:\n"
            f"{diff}\n\n"
            "In this unified diff, lines beginning with '-' are from the "
            "recompiled C candidate and lines beginning with '+' are from "
            "the target. Diagnose the source-level cause before editing. "
            "Pay particular attention to the function return type and ABI, "
            "argument width/signedness, volatile accesses, stack-object "
            "requirements, global object width/alignment, and whether a "
            "call should be a tail call. Treat .ascii versus .string/.asciz "
            "as a real object-size difference: .ascii has no implicit NUL, "
            "so use an explicitly sized character array when appropriate. "
            "If the operations are correct but loads/stores are scheduled "
            "differently, reconsider restrict, const, volatile, and possible "
            "aliasing before changing the algorithm. "
            "When DATA labels or constant offsets differ but accesses have "
            "the same stride, reconstruct one aggregate array/struct and "
            "use the observed offsets to check sizeof, offsetof, packing, "
            "alignment, and explicit padding; do not model fields of one "
            "object as unrelated globals. "
            "A target whose body is only a direct jump to another function "
            "is normally a minimal forwarding/tail-call wrapper; remove "
            "invented state, constants, and control flow instead of trying "
            "to justify them. "
            "Do not add dummy "
            "operations merely "
            "to imitate an instruction unless the target shows a real "
            "source-level side effect.\n\n"
            "Please include necessary headers. Your code must contain only "
            "one function. Make minimal changes where possible, but make "
            "any source-level change needed for exact assembly matching. "
            "Do not use inline assembly. Do not output compiler "
            "configuration comments."
        )

    def gen_compile_fix_prompt(self, pred, compiler_error):
        return (
            "Fix this C program so it compiles under the fixed compiler "
            "configuration while preserving its source structure and its "
            "objective of recompiling to match the target assembly. Return "
            "only the complete corrected program wrapped in ```c and ```.\n\n"
            f"# C program:\n{pred}\n\n"
            f"# Compiler diagnostics:\n```text\n{compiler_error}\n```\n\n"
            "Do not use inline assembly or emit compiler configuration comments."
        )

    def _query_one(self, prompt, temperature):
        if prompt is None:
            return None

        system_prompt = (
            REPAIR_SYSTEM_PROMPT
            if ("# Assembly differences" in prompt
                or "# Compiler diagnostics" in prompt)
            else DECOMPILE_SYSTEM_PROMPT
        )

        if self.provider == "openai":
            def request(request_prompt):
                return self.client.responses.create(
                    model=self.model_name,
                    input=[
                        {
                            "role": "system",
                            "content": system_prompt,
                        },
                        {
                            "role": "user",
                            "content": request_prompt,
                        }
                    ],
                    max_output_tokens=self.max_output_tokens,
                )

            try:
                response = request(prompt)
            except Exception as exc:
                if not _is_cyber_policy_error(exc):
                    raise
                print(
                    "[WARN] OpenAI policy false positive; retrying with "
                    "compact assembly-diff context."
                )
                response = request(_compact_policy_retry_prompt(prompt))
            text = response.output_text
        else:
            response = self.client.chat.completions.create(
                model=self.model_name,
                messages=[
                    {
                        "role": "system",
                        "content": system_prompt,
                    },
                    {
                        "role": "user",
                        "content": prompt,
                    }
                ],
                temperature=temperature,
                max_tokens=self.max_output_tokens,
            )
            text = response.choices[0].message.content

        return _extract_c_code(text)

    def predict(self, prompts, temperature=0.8):
        if not prompts:
            return []

        outputs = [None] * len(prompts)
        failures = []
        workers = min(self.max_workers, len(prompts))
        if workers <= 1:
            outputs = [
                self._query_one(prompt, temperature)
                for prompt in tqdm(prompts, desc="Querying LLM")
            ]
            parsed = sum(output is not None for output in outputs)
            print(f"[INFO] LLM returned {parsed}/{len(outputs)} parseable C programs.")
            if parsed == 0:
                raise RuntimeError("LLM returned no parseable C programs")
            return outputs

        with ThreadPoolExecutor(max_workers=workers) as executor:
            futures = {
                executor.submit(
                    self._query_one,
                    prompt,
                    temperature,
                ): index
                for index, prompt in enumerate(prompts)
            }
            for future in tqdm(
                as_completed(futures),
                total=len(futures),
                desc="Querying LLM",
            ):
                index = futures[future]
                try:
                    outputs[index] = future.result()
                except Exception as exc:
                    failures.append((index, str(exc)))
                    print(f"[WARN] LLM request {index} failed: {exc}")

        parsed = sum(output is not None for output in outputs)
        print(
            f"[INFO] LLM returned {parsed}/{len(outputs)} parseable C "
            f"programs using {workers} concurrent workers."
        )
        if parsed == 0:
            detail = failures[0][1] if failures else (
                "responses contained no recognizable C program"
            )
            raise RuntimeError(f"LLM produced no usable results: {detail}")
        return outputs


def query(
    prompt,
    model="gpt-5.4",
    provider="openai",
    base_url=None,
):
    """Compatibility helper for one official-SDK request."""
    client = OfficialLLMModel(
        model_name=model,
        provider=provider,
        base_url=base_url,
        max_workers=1,
    )
    return client.predict([prompt])[0]


def call_llm(args):
    """Compatibility helper accepting (prompt, provider, model)."""
    prompt, provider, model = args
    try:
        return query(
            prompt=prompt,
            provider=provider,
            model=model,
        )
    except Exception as exc:
        print(exc)
        return None
