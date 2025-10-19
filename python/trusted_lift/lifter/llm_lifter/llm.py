import os
import re
import time
from tqdm import tqdm
import multiprocessing as mp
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
    code = analyze(response, "c")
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
    
    def predict(self, asm: str, error: str = None, prev_best = None, p_code = None):
        prompt = self.gen_prompt(asm, [prev_best, error], p_code)
        prompts = [prompt] * self.n_parallel
        return self.call_llm(prompts)

    def gen_prompt(self, asm, error_info, p_code):
        if p_code == None:
            prompt =f"""Here is a disasembled assembly, what is the source C code?\n {asm}"""
        else:
            prompt =f"""Here is a decompiled pseudo code, what is the source C code? Make the C code as human readable as possible.\n {p_code}"""

        if error_info != None:
            code, error = error_info
            prompt += f"""
Your previous code is as follows:
{code}
The code has the following compilation error:
{error}
            """
    
        prompt += f"""
Return the output C program in the following format:
```c
(Your code here)
```
1. Remember to include headers.
2. The code should not be optimized (No vectorization and loop unroll).
3. Only output one function!
4. No neccesary boundary checking statements, as human-readable as possible.
        """
        return prompt