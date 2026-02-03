import json
import os

import re
import os
import openai
from openai import AzureOpenAI
import json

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
        return client.chat.completions.create(messages=msgs,
                                              max_tokens=4096,
                                              temperature=1.0,
                                              top_p=1.0, model=model)
    elif client_type == "openai":
        response = client.chat.completions.create(messages=msgs,
                                             model = model)
        if response != None:
            return response.choices[0].message.content
        else:
            return None
    else:
        assert 0

def gen_prompt(diff: str, pred: str):
    prompt = f"""
You are an expert reverse engineer and compiler-aware program analyst.

Your task is to reconstruct the most accurate high-level C code
based on:
1) Assembly differences
2) A potentially incorrect decompiled C implementation

The assembly diff shows the TRUE behavior and MUST be treated as ground truth.
[Assembly Diff]
{diff}

[Decompiled C Code (possibly incorrect)]
{pred}

REQUIREMENTS:
1. Return a C code wrapped with ```c\n put your code here \n```
    """
    return prompt

from pdec.compiler import Compiler
from pdec.utils import gen_diff, simplify_asm
if __name__ == "__main__":
    GCC = "../../scripts/cc/gcc/12/bin/gcc"
    cc = Compiler(compiler=GCC, flags=["-O3"], strip=False)
    with open("../motivation/dist_acc/e2e_200_eval.json", "r") as f:
        data = json.load(f)
    valid_tasks = []
    cnt = 0
    for name, info in data.items():
        gt_asm = info["asm"]
        best_code, best_dist, valid = None, 1, False
        for code, dist, v in zip(info["records"], info["dists"], info["valids"]):
            if dist < best_dist:
                best_code = code
                best_dist = dist
                valid = v

        if best_dist == 0:
            valid_tasks.append(name)
            continue
        if valid:
            valid_tasks.append(name)
           #continue
        if best_dist > 0.1:
            cnt += 1
            print([name, best_dist, valid])
        if name == "task_162":
            asm = cc.apply(best_code)
            diff = gen_diff(gt_asm, asm)
            prompt = gen_prompt(diff, best_code)
            print(query(prompt))
            assert 0
    print(len(data))
    print(len(valid_tasks)/ len(data))
    print(cnt)




    
