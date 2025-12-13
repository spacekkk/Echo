from transformers import AutoTokenizer, AutoModelForCausalLM
import torch
import re
from vllm import LLM, SamplingParams

class PDecModel:
    def __init__(self, n_gpus: int = 1):
        # Modify this
        self.model_path = '/nfs_global/S/bijun/models/pdec_1.3b_sft_p'
       #self.model_path = '/nfs_global/S/bijun/models/pdec_1.3b_rl_v1'
        self.tokenizer = AutoTokenizer.from_pretrained(self.model_path)
        self.max_new_tokens = 2048
        self.max_total_tokens = 4096
        self.model = LLM(
             model=self.model_path,
             tensor_parallel_size=n_gpus,
             max_model_len=self.max_total_tokens,
             gpu_memory_utilization=0.82,
        )
        self.sampling_params = SamplingParams(temperature = 1,
                                              max_tokens  = self.max_new_tokens,
                                              stop        = [self.tokenizer.eos_token])

    
    def postprosess_code(self, code: str):
        code = code.replace(self.tokenizer.eos_token,"")
        return code
    
    def preprocess_code(self, inp: str, prev_code: str = None):
        before = f"<|begin_of_sentence|>User: # This is the assembly code:\n{inp.strip()}"
        after = "\n# What is the source code?\nAssistent:"#prompt
        if prev_code != None:
            mid = f"# This is the previous c code:\n{prev_code.strip()}"
        else:
            mid = ""
        prompt = before + mid + after
        return prompt

    def predict_codes(self, inps: list, prevs: list = None):

        if prevs == None:
            prevs = [""] * len(inps)
        prompts = [(inp, prev, self.preprocess_code(inp, prev)) for inp, prev in zip(inps, prevs)]
        prompts_filtered = [x for x in prompts if self.tokenizer(x[2], return_tensors="pt")["input_ids"].numel() < self.max_total_tokens]
        print("Num inputs after filter : ", len(prompts_filtered))

        results = self.model.generate([x[2] for x in prompts_filtered], self.sampling_params)
        results = [x.outputs[0].text for x in results]
        return [(x[0], x[1], y) for x, y in zip(prompts_filtered, results)]
