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
                model="../../models/" + model_name,
                tensor_parallel_size=n_gpus,
                max_model_len=self.max_total_tokens,
                gpu_memory_utilization=0.85,
            )
            print("Model loaded")


    
    def postprosess_code(self, code: str):
        code = code.replace(self.tokenizer.eos_token,"")
        return code
    
    def preprocess_code(self, inp: str, error: str):
        if error == None:
            inp = "# What's the source code of the following assembly code:\n" + inp
        else:
            before = "# What's the refined source code of the following code:\n" + inp
            mid = "\n# It has the following error:\n Assembly Mismatch: \n" + error
            inp = before + mid 
        messages = [
            {"role": "user", "content": inp},
        ]
        prompt = self.tokenizer.apply_chat_template(messages, tokenize=False, add_generation_prompt=True)
        return prompt

    def predict_codes(self, names:list, inps: list, errors: list):
        prompts = [(name, self.preprocess_code(inp, error)) for name, inp, error in zip(names, inps, errors)]
        prompts_filtered = [x for x in prompts if self.tokenizer(x[-1], return_tensors="pt")["input_ids"].numel() < self.max_total_tokens]
        if not prompts_filtered:
            return []
        prompts = [x[-1] for x in prompts_filtered]
        if self.server != None:
            resp = self.client.completions.create(model=self.model_name,
                                                  prompt=prompts,
                                                  temperature=1,
                                                  max_tokens=self.max_new_tokens)
            results = [c.text for c in resp.choices]
        else:
            sampling_params = SamplingParams(
                temperature=1,
                max_tokens=self.max_new_tokens,
            )
            resp = self.client.generate(prompts, sampling_params)
            results = [[output.outputs[0].text] for output in resp]
        return [(x[0], y) for x, y in zip(prompts_filtered, results)]