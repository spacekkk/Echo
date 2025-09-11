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

def chat(args):
    prompt, lang_spec = args
    chatbot = ChatBot(model = "gpt-4o")
    response = chatbot.answer(prompt)
    code = analyze(response, lang_spec)
    return code


class LLMLifter:
    def __init__(self,  n_parallel: int = 1):
        assert n_parallel <= 10
        self.n_parallel = n_parallel
    
        self.asm = None
        self.prompts = []
        self.called_cnts = 0
    
    def call_llm(self, prompts: list, lang_spec: str = "c"):
        s = time.time()
        print("Waiting llm response ...")
        ctx = mp.get_context("spawn")
        res = []
        args = [[x, lang_spec] for x in prompts]
        codes = []
        if self.n_parallel == 1:
            code = chat(args[0])
            codes.append(code)
        else:
            with ctx.Pool(processes=self.n_parallel) as pool:
                results = pool.map(chat, args)
                for code in results:
                    codes.append(code)
        print("LLM responsed time ", time.time() - s)
        return codes
    
    def initialize(self, asm: str, lang_spec: str = "c"):
        self.asm = asm
        self.lang_spec = lang_spec
    
    def lift(self):
        prompt = lift_prompt(self.asm, self.lang_spec)
        prompts = [prompt] * self.n_parallel
        return self.call_llm(prompts)
    
    def fix_syntax(self, pred_codes: str, errors: str):
        prompts = [fix_syntax_prompt(errors[i], self.asm,
                                     pred_codes[i], self.lang_spec) for i in range(len(pred_codes))]
        return self.call_llm(prompts)

    def fix_semantic(self, pred_asms:str, pred_codes: str, errors: str):
        prompts = [fix_semantic_prompt(errors[i], self.asm,
                                       pred_codes[i], pred_asms[i], self.lang_spec) for i in range(len(pred_codes))]
        return self.call_llm(prompts)