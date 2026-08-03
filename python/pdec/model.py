import math
import os
import time
from multiprocessing import Pool, cpu_count
from typing import List, Optional, Tuple

from openai import OpenAI
from transformers import AutoTokenizer

# These packages are only required when vLLM runs locally.
try:
    from vllm import LLM, SamplingParams
except ImportError:
    LLM = None
    SamplingParams = None


def _process_chunk(
    args: Tuple[str, List[Optional[str]], int, int]
) -> List[Tuple[int, str]]:
    """
    Truncate tokens for one chunk of prompts.

    Returns:
        [(original index, truncated text), ...]
    """
    tokenizer_path, chunk, offset, max_num = args

    tokenizer = AutoTokenizer.from_pretrained(
        tokenizer_path,
        local_files_only=True,
    )

    output = []

    for i, text in enumerate(chunk):
        if text is None:
            continue

        input_ids = tokenizer(
            text,
            add_special_tokens=False,
        )["input_ids"]

        if len(input_ids) > max_num:
            input_ids = input_ids[:max_num]
            text = tokenizer.decode(
                input_ids,
                skip_special_tokens=False,
            )

        output.append((offset + i, text))

    return output


def trunc_prompts(
    tokenizer_path: str,
    prompts: List[Optional[str]],
    max_num: int,
    num_workers: Optional[int] = None,
) -> List[Tuple[int, str]]:
    """
    Truncate prompts in parallel so each has at most max_num tokens.

    Each result retains its prompt's index in the original list.
    """
    if not prompts:
        return []

    if num_workers is None:
        num_workers = min(32, cpu_count(), len(prompts))

    # Avoid multiprocessing for one prompt or one explicit worker.
    if num_workers <= 1:
        return _process_chunk(
            (tokenizer_path, prompts, 0, max_num)
        )

    chunk_size = math.ceil(len(prompts) / num_workers)
    tasks = []

    for worker_id in range(num_workers):
        start = worker_id * chunk_size
        end = min((worker_id + 1) * chunk_size, len(prompts))

        if start >= end:
            break

        tasks.append(
            (
                tokenizer_path,
                prompts[start:end],
                start,
                max_num,
            )
        )

    with Pool(processes=len(tasks)) as pool:
        chunk_results = pool.map(_process_chunk, tasks)

    output = []

    for chunk_result in chunk_results:
        output.extend(chunk_result)

    # multiprocessing normally preserves task order, but sort explicitly by
    # original index for robustness.
    output.sort(key=lambda item: item[0])

    return output


class PDecModel:
    def __init__(
        self,
        server: Optional[str],
        model_name: str,
        n_gpus: int = 1,
        request_batch_size: int = 256,
    ):
        """
        Args:
            server:
                Remote vLLM address, for example:
                "http://129.215.164.100:8000"

                If None, load the model locally through vLLM.

            model_name:
                Model name, for example "pdec-1.3b".

            n_gpus:
                Number of GPUs used in local vLLM mode.

            request_batch_size:
                Number of prompts in each remote HTTP request.
                Recommended values are 128, 256, or 512.
        """
        self.base_dir = os.path.dirname(os.path.abspath(__file__))
        self.model_name = model_name

        self.model_path = os.path.abspath(
            os.path.join(
                self.base_dir,
                "../../models",
                model_name,
            )
        )

        self.tokenizer_path = self.model_path

        if not os.path.isdir(self.tokenizer_path):
            raise FileNotFoundError(
                f"Tokenizer/model directory does not exist:\n"
                f"{self.tokenizer_path}"
            )

        self.tokenizer = AutoTokenizer.from_pretrained(
            self.tokenizer_path,
            local_files_only=True,
        )

        self.max_new_tokens = 2048
        self.max_total_tokens = 8192
        self.max_prompt_tokens = (
            self.max_total_tokens - self.max_new_tokens
        )

        if request_batch_size <= 0:
            raise ValueError(
                "request_batch_size must be greater than 0"
            )

        self.request_batch_size = request_batch_size
        self.server = server.rstrip("/") if server else None

        if self.server is not None:
            self.client = OpenAI(
                api_key="EMPTY",
                base_url=f"{self.server}/v1",
                timeout=None,
            )

            print(
                f"Using remote vLLM server: {self.server}"
            )
        else:
            if LLM is None or SamplingParams is None:
                raise ImportError(
                    "Local mode requires vLLM. Install it with:\n"
                    "python -m pip install vllm"
                )

            print(f"Loading local model: {self.model_path}")

            self.client = LLM(
                model=self.model_path,
                tensor_parallel_size=n_gpus,
                max_model_len=self.max_total_tokens,
                gpu_memory_utilization=0.85,
            )

            print("Model loaded")

    def gen_prompt(
        self,
        inp: str,
        sketch: Optional[str] = None,
        prev: Optional[str] = None,
    ) -> str:
        prefix = (
            "\n# What's the source code of the "
            "following assembly code:\n"
        )

        if sketch is None:
            content = prefix + inp
        else:
            content = prefix + sketch + inp

        messages = [
            {
                "role": "user",
                "content": content,
            }
        ]

        prompt = self.tokenizer.apply_chat_template(
            messages,
            tokenize=False,
            add_generation_prompt=True,
        )

        if prev is not None:
            prompt += prev

        return prompt

    def gen_repair_prompt(
        self,
        pred: str,
        diff: str,
    ) -> str:
        content = (
            "# Refine the following code based on "
            "assembly difference:\n"
            + pred
            + "\n# Assembly difference:\n"
            + diff
        )

        messages = [
            {
                "role": "user",
                "content": content,
            }
        ]

        return self.tokenizer.apply_chat_template(
            messages,
            tokenize=False,
            add_generation_prompt=True,
        )

    def gen_repair_prompt_v1(
        self,
        pred: str,
        asm: str,
    ) -> str:
        content = (
            "# Refine the following code based on "
            "the following assembly:\n"
            + pred
            + "\n# Assembly:\n"
            + asm
        )

        messages = [
            {
                "role": "user",
                "content": content,
            }
        ]

        return self.tokenizer.apply_chat_template(
            messages,
            tokenize=False,
            add_generation_prompt=True,
        )

    def _predict_remote(
        self,
        inputs: List[str],
        temperature: float,
    ) -> List[str]:
        """
        Call the remote vLLM /v1/completions endpoint in batches.
        """
        all_results: List[str] = []
        total = len(inputs)

        for start in range(
            0,
            total,
            self.request_batch_size,
        ):
            end = min(
                start + self.request_batch_size,
                total,
            )

            batch = inputs[start:end]

            print(
                f"Generating remote batch: "
                f"{start + 1}-{end}/{total}"
            )

            response = self.client.completions.create(
                model=self.model_name,
                prompt=batch,
                temperature=temperature,
                max_tokens=self.max_new_tokens,
            )

            # choice.index is the prompt index within the current request.
            batch_results: List[Optional[str]] = [
                None
            ] * len(batch)

            for choice in response.choices:
                index = choice.index

                if index < 0 or index >= len(batch_results):
                    raise RuntimeError(
                        f"Invalid choice index {index}; "
                        f"batch size is {len(batch_results)}"
                    )

                batch_results[index] = choice.text

            missing_indices = [
                i
                for i, result in enumerate(batch_results)
                if result is None
            ]

            if missing_indices:
                raise RuntimeError(
                    "vLLM did not return results for batch "
                    f"indices: {missing_indices}"
                )

            all_results.extend(
                result
                for result in batch_results
                if result is not None
            )

        return all_results

    def _predict_local(
        self,
        inputs: List[str],
        temperature: float,
    ) -> List[str]:
        sampling_params = SamplingParams(
            temperature=temperature,
            max_tokens=self.max_new_tokens,
        )

        responses = self.client.generate(
            inputs,
            sampling_params,
        )

        return [
            response.outputs[0].text
            for response in responses
        ]

    def predict(
        self,
        prompts: List[Optional[str]],
        temperature: float = 0.8,
        truncation_workers: Optional[int] = None,
    ) -> List[Optional[str]]:
        """
        Generate results for a list of prompts.

        None inputs are skipped and remain None in the returned list.
        """
        if not isinstance(prompts, list):
            raise TypeError("prompts must be a list")

        if len(prompts) == 0:
            raise ValueError("prompts must not be empty")

        truncation_start = time.time()

        indexed_prompts = trunc_prompts(
            tokenizer_path=self.tokenizer_path,
            prompts=prompts,
            max_num=self.max_prompt_tokens - 10,
            num_workers=truncation_workers,
        )

        print(
            "Prompt truncation time: "
            f"{time.time() - truncation_start:.2f}s"
        )

        if not indexed_prompts:
            return [None] * len(prompts)

        inputs = [
            prompt
            for _, prompt in indexed_prompts
        ]

        generation_start = time.time()

        if self.server is not None:
            generated_results = self._predict_remote(
                inputs=inputs,
                temperature=temperature,
            )
        else:
            generated_results = self._predict_local(
                inputs=inputs,
                temperature=temperature,
            )

        print(
            "Generation time: "
            f"{time.time() - generation_start:.2f}s"
        )

        if len(generated_results) != len(indexed_prompts):
            raise RuntimeError(
                "Number of generated results does not match "
                "number of submitted prompts: "
                f"{len(generated_results)} != "
                f"{len(indexed_prompts)}"
            )

        results: List[Optional[str]] = [
            None
        ] * len(prompts)

        for (
            original_index,
            _,
        ), prediction in zip(
            indexed_prompts,
            generated_results,
        ):
            results[original_index] = prediction

        return results
