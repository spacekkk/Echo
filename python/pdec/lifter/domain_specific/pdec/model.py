from transformers import AutoTokenizer, AutoModelForCausalLM
import torch
import re
import os
from vllm import LLM, SamplingParams
from openai import OpenAI

class PDecModel:
    def __init__(self, n_gpus: int = 1):
        # Modify this
        self.base_ir = os.path.dirname(os.path.abspath(__file__))
      # self.model_name = "pdec_1.3b_repair"
        self.model_name = "pdec_1.3b_sft_p"
        self.model_name = "pdec_1.3b_rl"
        self.tokenizer = AutoTokenizer.from_pretrained(os.path.join(self.base_ir, "../../../../../models/pdec_1.3b_repair") )
        self.max_new_tokens = 2048
        self.max_total_tokens = 8192
        self.client = OpenAI(
            api_key="EMPTY",
           #base_url="http://localhost:8000/v1",
            base_url= "http://10.200.80.12:8000/v1",
            timeout=None,
        )

    
    def postprosess_code(self, code: str):
        code = code.replace(self.tokenizer.eos_token,"")
        return code
    
    def preprocess_code(self, inp: str, prev_code: str):
        before = f"<|begin_of_sentence|>User: # This is the assembly code:\n{inp.strip()}"
        mid = f"# This is the previous c code:\n{prev_code.strip()}"
        after = "\n# What is the source code?\nAssistent:"#prompt
        prompt = before + mid + after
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