import os
import re
from concurrent.futures import ThreadPoolExecutor, as_completed

from openai import OpenAI
from tqdm import tqdm


OPENAI_BASE_URL = "https://api.openai.com/v1"
DEEPSEEK_BASE_URL = "https://api.deepseek.com"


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
        timeout=300,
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
        )

    def gen_prompt(self, asm, prev=None):
        content = (
            "Decompile the following assembly into functionally equivalent "
            "C source code.\n"
            "Return the complete program wrapped in ```c and ```.\n\n"
            "# Assembly:\n"
        )
        content += asm
        content += (
            "\n\nPlease include necessary headers. Your code must contain "
            "only one function. Preserve the assembly's behavior and avoid "
            "unnecessary optimization."
        )
        if prev is not None:
            content += f"\n\n# Previous candidate:\n{prev}"
        return content

    def gen_repair_prompt(self, pred, diff):
        return (
            "Correct the C program based on assembly code differences.\n"
            "Return the corrected program wrapped in ```c and ```.\n\n"
            f"# C program:\n{pred}\n\n"
            "# Assembly differences "
            "(- removes incorrect assembly, + inserts correct assembly):\n"
            f"{diff}\n\n"
            "Please include necessary headers. Your code must contain only "
            "one function. Make minimal changes and do not optimize it."
        )

    def _query_one(self, prompt, temperature):
        if prompt is None:
            return None

        if self.provider == "openai":
            response = self.client.responses.create(
                model=self.model_name,
                input=[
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
        workers = min(self.max_workers, len(prompts))
        if workers <= 1:
            return [
                self._query_one(prompt, temperature)
                for prompt in tqdm(prompts, desc="Querying LLM")
            ]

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
                    print(f"[WARN] LLM request {index} failed: {exc}")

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
