import math
import os
import time
import httpx
from concurrent.futures import ThreadPoolExecutor, as_completed
from typing import Dict, List, Optional, Union

from openai import OpenAI


class EchoModel:
    def __init__(
        self,
        server: Optional[str],
        model_name: str,
        n_gpus: int = 1,
        request_batch_size: int = 256,
        stats_workers: int = 32,
        timeout: Optional[float] = None,
    ):
        if server is None:
            raise ValueError("server must not be None")
        if request_batch_size <= 0 or stats_workers <= 0:
            raise ValueError("request_batch_size and stats_workers must be > 0")

        self.model_name = model_name
        self.server = server.rstrip("/")
        self.request_batch_size = request_batch_size
        self.stats_workers = stats_workers
        if timeout is None:
            timeout = float(os.environ.get("ECHO_REQUEST_TIMEOUT", "600"))
        if timeout <= 0:
            raise ValueError("timeout must be > 0")
        self.timeout = timeout

        max_conn = max(request_batch_size, stats_workers)
        self.http_client = httpx.Client(
            trust_env=False,
            timeout=httpx.Timeout(timeout, connect=min(timeout, 10.0)),
            limits=httpx.Limits(
                max_connections=max_conn,
                max_keepalive_connections=max_conn,
            ),
        )
        self.client = OpenAI(
            api_key="EMPTY",
            base_url=f"{self.server}/v1",
            timeout=timeout,
            http_client=self.http_client,
        )

        self.max_new_tokens = 4096
        self.max_total_tokens = self._get_max_model_len()
        self.max_prompt_tokens = self.max_total_tokens - self.max_new_tokens
        if self.max_prompt_tokens <= 0:
            raise ValueError(
                f"max_model_len={self.max_total_tokens} <= "
                f"max_new_tokens={self.max_new_tokens}"
            )

        print(f"Using remote vLLM server: {self.server}")
        print(
            f"Context length: {self.max_total_tokens}, "
            f"max prompt: {self.max_prompt_tokens}, "
            f"max generation: {self.max_new_tokens}"
        )

    def _get_max_model_len(self) -> int:
        r = self.http_client.get(f"{self.server}/v1/models")
        r.raise_for_status()
        models = r.json().get("data", [])
        if not models:
            raise RuntimeError("/v1/models returned no models")

        model = next(
            (m for m in models if m.get("id") == self.model_name),
            models[0] if len(models) == 1 else None,
        )
        if model is None:
            raise RuntimeError(
                f"Model {self.model_name!r} not found: "
                f"{[m.get('id') for m in models]}"
            )
        if "max_model_len" not in model:
            raise RuntimeError(f"No max_model_len in model info: {model}")

        return int(model["max_model_len"])

    def gen_prompt(
        self,
        inp: str,
        prev: Optional[str] = None,
        config: Optional[str] = None,
    ) -> List[Dict[str, str]]:
        return [{
            "role": "user",
            "content": "# What's the source code of the following assembly code:\n" + inp,
        }]

    def gen_repair_prompt(
        self,
        pred: str,
        diff: str,
        target_asm: Optional[str] = None,
        config: Optional[str] = None,
    ) -> List[Dict[str, str]]:
        del target_asm, config
        return [{
            "role": "user",
            "content": (
                "# Refine the following code based on assembly difference:\n"
                f"{pred}\n# Assembly difference:\n{diff}"
            ),
        }]

    def gen_repair_prompt_v1(self, pred: str, asm: str) -> List[Dict[str, str]]:
        return [{
            "role": "user",
            "content": (
                "# Refine the following code based on the following assembly:\n"
                f"{pred}\n# Assembly:\n{asm}"
            ),
        }]

    def _get_prompt_token_count(self, messages: List[Dict[str, str]]) -> int:
        r = self.http_client.post(
            f"{self.server}/tokenize",
            json={"model": self.model_name, "messages": messages},
        )
        r.raise_for_status()
        tokens = r.json().get("tokens")
        if tokens is None:
            raise RuntimeError(f"/tokenize response has no tokens: {r.json()}")
        return len(tokens)

    def _get_prompt_token_counts(
        self,
        inputs: List[List[Dict[str, str]]],
    ) -> List[int]:
        counts: List[Optional[int]] = [None] * len(inputs)
        workers = min(self.stats_workers, len(inputs))

        with ThreadPoolExecutor(max_workers=workers) as ex:
            futures = {
                ex.submit(self._get_prompt_token_count, x): i
                for i, x in enumerate(inputs)
            }
            for n, f in enumerate(as_completed(futures), 1):
                counts[futures[f]] = f.result()
                if n % 500 == 0:
                    print(f"Tokenized prompts: {n}/{len(inputs)}")

        if any(x is None for x in counts):
            raise RuntimeError("Failed to obtain all token counts")
        return [int(x) for x in counts]

    @staticmethod
    def _percentile(v: List[int], p: float) -> float:
        if not v:
            return 0.0
        if len(v) == 1:
            return float(v[0])
        pos = (len(v) - 1) * p
        lo, hi = math.floor(pos), math.ceil(pos)
        if lo == hi:
            return float(v[lo])
        w = pos - lo
        return v[lo] * (1 - w) + v[hi] * w

    def _print_token_statistics(self, token_counts: List[int]) -> None:
        if not token_counts:
            return

        v = sorted(token_counts)
        n = len(v)
        print("\n=== Prompt token statistics ===")
        print(f"count: {n}")
        print(f"min:   {v[0]}")
        print(f"mean:  {sum(v) / n:.1f}")
        for p in (25, 50, 75, 90, 95, 99):
            print(f"p{p}:   {self._percentile(v, p / 100):.0f}")
        print(f"max:   {v[-1]}")

        bins = [
            (0, 1024), (1025, 2048), (2049, 3072),
            (3073, 4096), (4097, 5120),
            (5121, self.max_prompt_tokens),
        ]
        print("\n=== Token distribution ===")
        for lo, hi in bins:
            if lo <= hi:
                c = sum(lo <= x <= hi for x in v)
                print(f"{lo:4d}-{hi:4d}: {c:6d} ({c / n:6.2%})")

        over = [x for x in v if x > self.max_prompt_tokens]
        removed = [x - self.max_prompt_tokens for x in over]

        print(
            f">{self.max_prompt_tokens:4d}: "
            f"{len(over):6d} ({len(over) / n:6.2%})"
        )
        print("\n=== Prompt truncation ===")
        print(f"truncated: {len(over)}/{n} ({len(over) / n:.2%})")
        print(f"tokens removed: {sum(removed)}")
        if removed:
            print(f"avg removed: {sum(removed) / len(removed):.1f}")
            print(f"max removed: {max(removed)}")
        print()

    def _predict_one(
        self,
        messages: Union[str, List[Dict[str, str]]],
        temperature: float,
    ) -> str:
        kwargs = dict(
            model=self.model_name,
            temperature=temperature,
            max_tokens=self.max_new_tokens,
            extra_body={"truncate_prompt_tokens": self.max_prompt_tokens},
        )

        if isinstance(messages, str):
            r = self.client.completions.create(prompt=messages, **kwargs)
            if not r.choices:
                raise RuntimeError("vLLM returned no choices")
            return r.choices[0].text or ""

        r = self.client.chat.completions.create(messages=messages, **kwargs)
        if not r.choices:
            raise RuntimeError("vLLM returned no choices")
        return r.choices[0].message.content or ""

    def _predict_remote(
        self,
        inputs: List[Union[str, List[Dict[str, str]]]],
        temperature: float,
    ) -> List[str]:
        results: List[Optional[str]] = [None] * len(inputs)

        for start in range(0, len(inputs), self.request_batch_size):
            end = min(start + self.request_batch_size, len(inputs))
            batch = inputs[start:end]
            print(f"Generating remote batch: {start + 1}-{end}/{len(inputs)}")

            with ThreadPoolExecutor(max_workers=len(batch)) as ex:
                futures = {
                    ex.submit(self._predict_one, x, temperature): i
                    for i, x in enumerate(batch)
                }
                for f in as_completed(futures):
                    results[start + futures[f]] = f.result()

        if any(x is None for x in results):
            raise RuntimeError("vLLM did not return all results")
        return [str(x) for x in results]

    def predict(
        self,
        prompts: List[Optional[Union[str, List[Dict[str, str]]]]],
        temperature: float = 0.8,
        truncation_workers: Optional[int] = None,
    ) -> List[Optional[str]]:
        if not isinstance(prompts, list):
            raise TypeError("prompts must be a list")
        if not prompts:
            raise ValueError("prompts must not be empty")

        indexed = [(i, p) for i, p in enumerate(prompts) if p is not None]
        if not indexed:
            return [None] * len(prompts)

        inputs = [p for _, p in indexed]

        print(
            f"Tokenizing {len(inputs)} prompts with "
            f"{min(self.stats_workers, len(inputs))} workers...",
            flush=True,
        )
        token_counts = self._get_prompt_token_counts(inputs)
        self._print_token_statistics(token_counts)

        t = time.time()
        generated = self._predict_remote(inputs, temperature)
        print(f"Generation time: {time.time() - t:.2f}s")

        results: List[Optional[str]] = [None] * len(prompts)
        for (i, _), pred in zip(indexed, generated):
            results[i] = pred
        return results
