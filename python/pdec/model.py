from transformers import AutoTokenizer, AutoModelForCausalLM
import torch
import re
import os
from vllm import LLM, SamplingParams
from openai import OpenAI
import time

from transformers import AutoTokenizer
from multiprocessing import Pool, cpu_count
import math
import warnings

from pdec.normalize import recover_code


def _process_chunk(args):
    tokenizer_path, chunk, offset, max_num = args
    tokenizer = AutoTokenizer.from_pretrained(tokenizer_path)
    out = []
    for i, text in enumerate(chunk):
        if text == None:
            continue
        n = tokenizer(text, return_tensors="pt")["input_ids"].numel()
        if n < max_num:
            out.append((offset + i, text))
    return out

def filter_prompts(tokenizer_path, prompts, max_num, num_workers=None):
    if num_workers is None:
        num_workers = min(32, cpu_count())
    n = len(prompts)
    chunk_size = math.ceil(n / num_workers)
    tasks = []
    for k in range(num_workers):
        start = k * chunk_size
        end = min((k + 1) * chunk_size, n)
        if start >= end:
            break
        tasks.append((tokenizer_path, prompts[start:end], start, max_num))
    with Pool(num_workers) as pool:
        results = pool.map(_process_chunk, tasks)
    out = []
    for r in results:
        out.extend(r)
    return out


class PDecModel:
    def __init__(self, server:str , model_name: str, n_gpus: int):
        self.base_dir = os.path.dirname(os.path.abspath(__file__))
        self.model_name = model_name
        self.tokenizer_path = os.path.join(self.base_dir, "../../models/" + model_name)
        self.tokenizer = AutoTokenizer.from_pretrained(self.tokenizer_path)
        self.max_new_tokens = 4096
        self.max_total_tokens = 8192
        self.max_prompt_tokens = self.max_total_tokens - self.max_new_tokens
        self.server = server
        if server != None:
            self.client = OpenAI(
                api_key="EMPTY",
                base_url= server + "/v1",
                timeout=None,
            )
        else:
            print("Loading model")
            self.client = LLM(
                model=self.base_dir + "/../../models/" + model_name,
                tensor_parallel_size=n_gpus,
                max_model_len=self.max_total_tokens,
                gpu_memory_utilization=0.85,
            )
            print("Model loaded")

    def gen_prompt(self, inp: str, sketch: str):
        inp = "\n# What's the source code of the following assembly code:\n" + inp
        messages = [
            {"role": "user", "content": inp},
        ]
        prompt = self.tokenizer.apply_chat_template(messages, tokenize=False,
                                                   add_generation_prompt=True)
        if sketch != None:
            sketch_lines = sketch.split("\n")
            sketch = "\n".join(sketch_lines[: len(sketch_lines)])
            return prompt + sketch
        return prompt

    def predict(self, prompts: list, need_recover: bool = True):
        s = time.time()
        prompts_ = filter_prompts(self.tokenizer_path, prompts, self.max_prompt_tokens)
        if prompts_ == []:
            return [None] * len(prompts)
        print("Ignore %d due to context length."%(len(prompts) - len(prompts_)))
        print("Time spent : ", time.time() - s)

        inps = [x[-1] for x in prompts_]
        if self.server != None:
            resp = self.client.completions.create(model=self.model_name,
                                                  prompt=inps, temperature=0.8,
                                                  max_tokens=self.max_new_tokens)
            results = [c.text for c in resp.choices]
        else:
            sampling_params = SamplingParams(temperature=0.8, max_tokens=self.max_new_tokens,)
            resp = self.client.generate(inps, sampling_params)
            results = [output.outputs[0].text for output in resp]
        
        res = [None] * len(prompts)
        for (idx, inp), pred in zip(prompts_, results):
            res[idx] = pred
        return res
