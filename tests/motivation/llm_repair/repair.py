from pdec.compiler import Compiler
from pdec.utils import gen_diff, simplify_asm, gen_asm_sketch
from pdec.disassembler import DisAssembler
import json
import os

import re
import os
import openai
from openai import AzureOpenAI
import json
cc_path = "../../../scripts/cc/gcc/12/bin/gcc"
cc = Compiler(compiler=cc_path, flags=["-O3"], strip=False)

rec_path = "../dist_acc/pdec-1.3b-sft_200_eval.json"

def query(message, client_type = "azure", model = "gpt-4o"):
    msgs = [{"role": "user", "content": message}]

    if client_type == "openai":
        openai.base_url = 'https://aigc.x-see.cn/v1/'
        openai.api_key = os.getenv("OPENAI_API_KEY")
        client = openai
    else:
        client = AzureOpenAI(api_version        = "2024-12-01-preview",
                             azure_endpoint     = "https://iprc1.cognitiveservices.azure.com/",
                             api_key            = os.getenv("AZURE_API_KEY"),)
        model = "junbi-" + model

    if client_type == "azure":
        response = client.chat.completions.create(messages=msgs,
                                                  max_tokens=4096,
                                                  temperature=0.0,
                                                  top_p=1.0, model=model)
        if response != None:
            response = response.choices[0].message.content
    elif client_type == "openai":
        response = client.chat.completions.create(messages=msgs,
                                             model = model)
        if response != None:
            response = response.choices[0].message.content
    if response == None:
        return None
    else:
        pattern = rf'```c\s*(.*?)\s*```'
        matches = re.findall(pattern, response, re.DOTALL)
        if not matches:
            return None
        else:
            # Use the longest answer
            longest = max(matches, key=lambda x: len(x.strip()))
            return longest

def gen_prompt(diff: str, pred: str):
    prompt = f"""
You are an expert reverse engineer and compiler-aware program analyst.

Your task is to refine a given C implementation to minizie the assembly differences.
based on:
1) Assembly differences
2) A potentially incorrect decompiled C implementation (Your answer cannot be too much different from this)

[Assembly Diff]
{diff}

[Decompiled C Code (possibly incorrect)]
{pred}

REQUIREMENTS:
1. Return a C code wrapped with ```c\n put your code here \n```
2. First infer the reason for the differences, and then modify the code.
    """
    return prompt

def find_tasks():
    with open(rec_path, "r") as f:
        data = json.load(f)
    valid_tasks, res = [], []
    for name, info in data.items():
        best_code, best_dist, valid = None, 1, False
        for code, dist, v in zip(info["records"], info["dists"], info["valids"]):
            if dist <= best_dist:
                best_code = code
                best_dist = dist
                valid = v
        if best_dist == 0 or valid:
            valid_tasks.append(name)
            continue
        gt_asm = info["asm"]
        sk1 = gen_asm_sketch(gt_asm)
        asm_ = cc.apply(best_code)
        asm = simplify_asm(asm_)
        sk2 = gen_asm_sketch(asm)
        if sk1 == sk2:
            res.append((name, gt_asm, asm_, best_code, best_dist))
    with open("repair.json", "w") as f:
        json.dump(res, f, indent = 2)

def repair_tasks():
    cnt = 0
    with open("repair.json", "r") as f:
        datas = json.load(f)
    for tup in datas:
        name, gt_asm, pred_asm, best_code, best_dist = tup
        
        diff = gen_diff(gt_asm, pred_asm)
        prompt = gen_prompt(diff, best_code)
        pred = query(prompt)
        if pred == None:
            continue
        asm_new = cc.apply(pred)
        dist = edit_dist(gt_asm, asm_new)
        print(pred)
        print([name, best_dist, valid])
        print([best_dist, dist])

if __name__ == "__main__":
   #find_tasks()
    repair_tasks()




    
