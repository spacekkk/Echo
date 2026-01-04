from transformers import AutoTokenizer, AutoModelForCausalLM
import torch
import re
import os
from vllm import LLM, SamplingParams
from openai import OpenAI

class PDecModel:
    def __init__(self, server:str , model_name: str, n_gpus: int):
        self.base_dir = os.path.dirname(os.path.abspath(__file__))
        self.model_name = model_name
        self.tokenizer = AutoTokenizer.from_pretrained(os.path.join(self.base_dir,
                                        "../../models/" + model_name) )
        self.max_new_tokens = 2048
        self.max_total_tokens = 8192
        self.client = OpenAI(
            api_key="EMPTY",
            base_url= server + "/v1",
            timeout=None,
        )

    
    def postprosess_code(self, code: str):
        code = code.replace(self.tokenizer.eos_token,"")
        return code
    
    def preprocess_code(self, inp: str, prev: tuple):
        if prev == (None, None):
            inp = "# What's the source code of the following assembly code:\n" + inp
        else:
            code, error = prev
            before = "# What's the refined source code of the following code:\n" + code 
            mid = "\n# It has the following error:\n" + error
            inp = before + mid 
        messages = [
            {"role": "user", "content": inp},
        ]
        prompt = self.tokenizer.apply_chat_template(messages, tokenize=False, add_generation_prompt=True)
        return prompt

    def predict_codes(self, names:list, inps: list, prevs: list):
        prompts = [(name, self.preprocess_code(inp, prev)) for name, inp, prev in zip(names, inps, prevs)]
        prompts_filtered = [x for x in prompts if self.tokenizer(x[-1], return_tensors="pt")["input_ids"].numel() < self.max_total_tokens]
        if not prompts_filtered:
            return []
        resp = self.client.completions.create(model=self.model_name,
                                              prompt=[x[-1] for x in prompts_filtered],
                                              temperature=1,
                                              max_tokens=self.max_new_tokens)
        results = [c.text for c in resp.choices]
        return [(x[0], y) for x, y in zip(prompts_filtered, results)]