import math
import time
import httpx
from concurrent.futures import ThreadPoolExecutor, as_completed
from typing import Dict, List, Optional

from openai import OpenAI


class PDecModel:
    def __init__(
        self,
        server: Optional[str],
        model_name: str,
        n_gpus: int = 1,
        request_batch_size: int = 256,
        stats_workers: int = 32,
    ):
        if server is None:
            raise ValueError("server must not be None")
        if request_batch_size <= 0:
            raise ValueError("request_batch_size must be greater than 0")
        if stats_workers <= 0:
            raise ValueError("stats_workers must be greater than 0")

        self.model_name = model_name
        self.server = server.rstrip("/")
        self.request_batch_size = request_batch_size
        self.stats_workers = stats_workers

        self.max_new_tokens = 2048
        self.max_total_tokens = 8192
        self.max_prompt_tokens = self.max_total_tokens - self.max_new_tokens

        max_connections = max(request_batch_size, stats_workers)
        self.http_client = httpx.Client(
            trust_env=False,
            timeout=None,
            limits=httpx.Limits(
                max_connections=max_connections,
                max_keepalive_connections=max_connections,
            ),
        )

        self.client = OpenAI(
            api_key="EMPTY",
            base_url=f"{self.server}/v1",
            timeout=None,
            http_client=self.http_client,
        )

        print(f"Using remote vLLM server: {self.server}")
        print(
            f"Context length: {self.max_total_tokens}, "
            f"max prompt: {self.max_prompt_tokens}, "
            f"max generation: {self.max_new_tokens}"
        )

    def gen_prompt(
        self,
        inp: str,
        prev: Optional[str] = None,
        config: Optional[str] = None,
    ) -> List[Dict[str, str]]:
        content = "# What's the source code of the following assembly code:\n" + inp
        return [{"role": "user", "content": content}]

    def gen_repair_prompt(self, pred: str, diff: str) -> List[Dict[str, str]]:
        content = (
            "# Refine the following code based on assembly difference:\n"
            + pred
            + "\n# Assembly difference:\n"
            + diff
        )
        return [{"role": "user", "content": content}]

    def gen_repair_prompt_v1(self, pred: str, asm: str) -> List[Dict[str, str]]:
        content = (
            "# Refine the following code based on the following assembly:\n"
            + pred
            + "\n# Assembly:\n"
            + asm
        )
        return [{"role": "user", "content": content}]

    def _get_prompt_token_count(self, messages: List[Dict[str, str]]) -> int:
        response = self.http_client.post(
            f"{self.server}/tokenize",
            json={"model": self.model_name, "messages": messages},
        )
        response.raise_for_status()

        data = response.json()
        token_ids = data.get("tokens")
        if token_ids is None:
            raise RuntimeError(f"/tokenize response does not contain 'tokens': {data}")

        return len(token_ids)

    def _get_prompt_token_counts(
        self,
        inputs: List[List[Dict[str, str]]],
    ) -> List[int]:
        counts: List[Optional[int]] = [None] * len(inputs)
        workers = min(self.stats_workers, len(inputs))

        with ThreadPoolExecutor(max_workers=workers) as executor:
            futures = {
                executor.submit(self._get_prompt_token_count, messages): i
                for i, messages in enumerate(inputs)
            }

            for completed, future in enumerate(as_completed(futures), 1):
                index = futures[future]
                counts[index] = future.result()

                if completed % 500 == 0:
                    print(f"Tokenized prompts: {completed}/{len(inputs)}")

        missing = [i for i, count in enumerate(counts) if count is None]
        if missing:
            raise RuntimeError(f"Failed to obtain token counts for indices: {missing}")

        return [count for count in counts if count is not None]

    @staticmethod
    def _percentile(sorted_values: List[int], percentile: float) -> float:
        if not sorted_values:
            return 0.0
        if len(sorted_values) == 1:
            return float(sorted_values[0])

        pos = (len(sorted_values) - 1) * percentile
        lower = math.floor(pos)
        upper = math.ceil(pos)

        if lower == upper:
            return float(sorted_values[lower])

        weight = pos - lower
        return sorted_values[lower] * (1 - weight) + sorted_values[upper] * weight

    def _print_token_statistics(self, token_counts: List[int]) -> None:
        if not token_counts:
            return

        values = sorted(token_counts)
        total = len(values)
        mean = sum(values) / total

        print("\n=== Prompt token statistics ===")
        print(f"count: {total}")
        print(f"min:   {values[0]}")
        print(f"mean:  {mean:.1f}")
        print(f"p25:   {self._percentile(values, 0.25):.0f}")
        print(f"p50:   {self._percentile(values, 0.50):.0f}")
        print(f"p75:   {self._percentile(values, 0.75):.0f}")
        print(f"p90:   {self._percentile(values, 0.90):.0f}")
        print(f"p95:   {self._percentile(values, 0.95):.0f}")
        print(f"p99:   {self._percentile(values, 0.99):.0f}")
        print(f"max:   {values[-1]}")

        bins = [
            (0, 1024),
            (1025, 2048),
            (2049, 3072),
            (3073, 4096),
            (4097, 5120),
            (5121, self.max_prompt_tokens),
        ]

        print("\n=== Token distribution ===")
        for low, high in bins:
            count = sum(low <= value <= high for value in values)
            print(f"{low:4d}-{high:4d}: {count:6d} ({count / total:6.2%})")

        over_limit = [value for value in values if value > self.max_prompt_tokens]
        print(
            f">{self.max_prompt_tokens:4d}: "
            f"{len(over_limit):6d} ({len(over_limit) / total:6.2%})"
        )

        removed = [value - self.max_prompt_tokens for value in over_limit]

        print("\n=== Prompt truncation ===")
        print(
            f"truncated: {len(over_limit)}/{total} "
            f"({len(over_limit) / total:.2%})"
        )

        if removed:
            print(f"tokens removed: {sum(removed)}")
            print(f"avg removed: {sum(removed) / len(removed):.1f}")
            print(f"max removed: {max(removed)}")
        else:
            print("tokens removed: 0")

        print()

    def _predict_one(
        self,
        messages: List[Dict[str, str]],
        temperature: float,
    ) -> str:
        response = self.client.chat.completions.create(
            model=self.model_name,
            messages=messages,
            temperature=temperature,
            max_tokens=self.max_new_tokens,
            extra_body={"truncate_prompt_tokens": self.max_prompt_tokens},
        )

        if not response.choices:
            raise RuntimeError("vLLM returned no choices")

        return response.choices[0].message.content or ""

    def _predict_remote(
        self,
        inputs: List[List[Dict[str, str]]],
        temperature: float,
    ) -> List[str]:
        total = len(inputs)
        results: List[Optional[str]] = [None] * total

        for start in range(0, total, self.request_batch_size):
            end = min(start + self.request_batch_size, total)
            batch = inputs[start:end]

            print(f"Generating remote batch: {start + 1}-{end}/{total}")

            with ThreadPoolExecutor(max_workers=len(batch)) as executor:
                futures = {
                    executor.submit(self._predict_one, messages, temperature): i
                    for i, messages in enumerate(batch)
                }

                for future in as_completed(futures):
                    local_index = futures[future]
                    results[start + local_index] = future.result()

        missing = [i for i, result in enumerate(results) if result is None]
        if missing:
            raise RuntimeError(f"vLLM did not return results for indices: {missing}")

        return [result for result in results if result is not None]

    def predict(
        self,
        prompts: List[Optional[List[Dict[str, str]]]],
        temperature: float = 0.8,
        truncation_workers: Optional[int] = None,
    ) -> List[Optional[str]]:
        if not isinstance(prompts, list):
            raise TypeError("prompts must be a list")
        if not prompts:
            raise ValueError("prompts must not be empty")

        indexed_prompts = [(i, prompt) for i, prompt in enumerate(prompts) if prompt is not None]
        if not indexed_prompts:
            return [None] * len(prompts)

        inputs = [prompt for _, prompt in indexed_prompts]

        stats_start = time.time()
        token_counts = self._get_prompt_token_counts(inputs)
        print(f"Prompt token statistics time: {time.time() - stats_start:.2f}s")
        self._print_token_statistics(token_counts)

        generation_start = time.time()
        generated_results = self._predict_remote(inputs, temperature)
        print(f"Generation time: {time.time() - generation_start:.2f}s")

        if len(generated_results) != len(indexed_prompts):
            raise RuntimeError(
                "Number of generated results does not match submitted prompts: "
                f"{len(generated_results)} != {len(indexed_prompts)}"
            )

        results: List[Optional[str]] = [None] * len(prompts)
        for (original_index, _), prediction in zip(indexed_prompts, generated_results):
            results[original_index] = prediction

        return results