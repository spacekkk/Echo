import os
import re
import time
from tqdm import tqdm
import multiprocessing as mp
from .prompts import *
from .chatbot import *

def analyze(text, language='json'):
    pattern = rf'```{language}\s*(.*?)\s*```'
    matches = re.findall(pattern, text, re.DOTALL)
    if not matches:
        return ""
    # Use the longest answer
    longest = max(matches, key=lambda x: len(x.strip()))
    return longest.strip()

def chat(prompt):
    chatbot = ChatBot(model = "gpt-4o")
    response = chatbot.answer(prompt)
    code = analyze(response, "llvm")
    return code


class LLMLifter:
    def __init__(self,  n_parallel: int = 5):
        assert n_parallel <= 10
        self.n_parallel = n_parallel
    
        self.asm = None
        self.prompts = []
        self.called_cnts = 0
    
    def call_llm(self, prompts: list):
        s = time.time()
        print("Waiting llm response ...")
        ctx = mp.get_context("spawn")
        res = []
        codes = []
        if self.n_parallel == 1:
            code = chat(prompts[0])
            codes.append(code)
        else:
            with ctx.Pool(processes=self.n_parallel) as pool:
                results = pool.map(chat, prompts)
                for code in results:
                    codes.append(code)
        print("LLM responsed time ", time.time() - s)
        return codes
    
    def lift(self, asm: str):
        prompt = lift_prompt(asm)
        prompts = [prompt] * self.n_parallel
        return self.call_llm(prompts)
    
    def fix_syntax(self, gt_asm: str, pred_code: str, error: str):
        prompt = fix_syntax_prompt(gt_asm, pred_code, error)
        prompts = [prompt] * self.n_parallel
        return self.call_llm(prompts)

    def fix_semantic(self, gt_asm: str, pred_asm:str, pred_code: str):
        prompt = fix_semantic_prompt(self.asm, pred_asm, pred_code)
        prompts = [prompt] * self.n_parallel
        return self.call_llm(prompts)