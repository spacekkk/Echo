import os
import re
from concurrent.futures import ThreadPoolExecutor, as_completed

from openai import OpenAI
from tqdm import tqdm


OPENAI_BASE_URL = "https://api.openai.com/v1"
DEEPSEEK_BASE_URL = "https://api.deepseek.com"

REPAIR_SYSTEM_PROMPT = """You are an expert in C, compiler optimization, and x86-64 assembly. Your task is to repair decompiled C so that compiling it with the fixed compiler configuration reproduces the target assembly as exactly as possible. Focus on ABI-visible types, integer width and signedness, casts, memory access width, branch structure, and tail calls. Think through the repair internally, but output only one self-contained compilable C program in a ```c block. Never use inline assembly, including asm, __asm, or __asm__. Never emit or modify compiler configuration comments."""

DECOMPILE_SYSTEM_PROMPT = """You are an expert in C, compiler optimization, and x86-64 assembly. Decompile the supplied assembly into one self-contained compilable C program using only C constructs. Infer the compiler and optimization flags that most likely produced the assembly. The first two lines inside the C block must be exactly in this format:
// Config: <compiler> || <flags>
// <|end_of_config|>
For example:
// Config: gcc-13 || -O0
// <|end_of_config|>
Think through the translation internally, but output only the configured C program in a ```c block. Never use inline assembly, including asm, __asm, or __asm__."""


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
            "Decompile the following assembly into functionally equivalent "
            "C source code.\n"
            "Return the complete program wrapped in ```c and ```.\n\n"
            "# Assembly:\n"
        )
        content += asm
        if config is None:
            content += (
                "\n\nInfer the compiler configuration and put these two lines "
                "at the very beginning of the C block:\n"
                "// Config: <compiler> || <flags>\n"
                "// <|end_of_config|>\n"
                "Example: // Config: gcc-13 || -O0 followed by the "
                "end-of-config line."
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
            "kind."
        )
        if prev is not None:
            content += f"\n\n# Previous candidate:\n{prev}"
        return content

    def gen_repair_prompt(self, pred, diff, target_asm=None):
        target_block = ""
        if target_asm is not None:
            target_block = (
                "# Original target assembly (not recompiled):\n"
                f"```asm\n{target_asm}\n```\n\n"
            )
        return (
            "Repair the C program to match the original target assembly "
            "under the fixed compiler configuration.\n"
            "Return the corrected program wrapped in ```c and ```.\n\n"
            f"# C program:\n{pred}\n\n"
            f"{target_block}"
            "# Assembly differences "
            "between the target and the recompiled candidate:\n"
            f"{diff}\n\n"
            "Please include necessary headers. Your code must contain only "
            "one function. Make minimal changes where possible, but make "
            "any source-level change needed for exact assembly matching. "
            "Do not use inline assembly. Do not output compiler "
            "configuration comments."
        )

    def gen_compile_fix_prompt(self, pred, compiler_error):
        return (
            "Fix this C program so it compiles under the fixed compiler "
            "configuration. Preserve its intended behavior and return only "
            "the complete corrected program wrapped in ```c and ```.\n\n"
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
            response = self.client.responses.create(
                model=self.model_name,
                input=[
                    {
                        "role": "system",
                        "content": system_prompt,
                    },
                    {
                        "role": "user",
                        "content": prompt,
                    }
                ],
                max_output_tokens=self.max_output_tokens,
            )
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
