import os
import time
from pdec.utils import *
import openai
from openai import AzureOpenAI
from tqdm import tqdm
from pdec.compiler import compile_codes
from pdec.model import PDecModel

def query(prompt, client_type = "azure", model = "gpt-5-mini"):
    if model in ["Qwen3-4B"]:
        model = PDecModel("http://10.200.80.14:8000", model, 8)
        res = model.predict([prompt])[0]
        return res
    if prompt == None:
        return None
    msgs = [{"role": "user", "content" : prompt}]
    if client_type == "openai":
        openai.base_url = 'https://aigc.x-see.cn/v1/'
        openai.api_key = os.getenv("OPENAI_API_KEY")
        client = openai
    elif client_type == "openai_official":
        client = openai.OpenAI(api_key=os.getenv("OPENAI_API_KEY"))
    else:
        client = AzureOpenAI(api_version        = "2024-12-01-preview",
                             azure_endpoint     = "https://iprc1.cognitiveservices.azure.com/",
                             api_key            = os.getenv("AZURE_API_KEY"),)
        if model == "gpt-5-mini":
            model = "bijun-" + model
        else:
            model = "junbi-" + model

    if client_type == "azure":
        response = client.chat.completions.create(messages=msgs,
                                                  model=model)
        if response != None:
            response = response.choices[0].message.content
    elif client_type == "openai":
        response = client.chat.completions.create(messages=msgs,
                                                  model=model)
        if response != None:
            response = response.choices[0].message.content
    elif client_type == "openai_official":
        response = client.responses.create(
            model=model,
            input=[
                {
                    "role": "user",
                    "content": prompt
                }
            ],
            max_output_tokens=8192,
            reasoning={"effort": "medium"},
        )
        if response != None:
            response = response.output_text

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


def call_llm(args):
    prompt, client_type, model = args
    try:
        return query(prompt, client_type, model)
    except Exception as ex:
        print(ex)
    return None

def gen_prompt(diff: str, pred: str):
    prompt = f"""
    Correct the C program based on assembly code differences.
    Return the corrected program wrapped with ```c  ```.

    C program:
    {pred}

    Assembly differences (- represents remove incorrect, + represents insert correct):
    {diff}

    Please include necessary headers.
    Your code should consist of only one function.
    Make minimal code changes and do not optimize the function.

    """
    return prompt

def repair(tups, rounds = 10,
          client_type = "azure", model = "gpt-4o",
          n_parallel = 32, timeout =120):
    for r in tqdm(range(rounds)): 
        # Solve
        args = []
        for idx, tup in enumerate(tups):
            name, gt_asm, pred_asm, pred, dist, config = tup
            if dist > 0:
                # Start new conversation
                diff = gen_diff(simplify_asm(gt_asm), simplify_asm(pred_asm))
                prompt = gen_prompt(diff, pred)
            else:
                prompt = None
            args.append((prompt, client_type, model))
        if n_parallel == 1:
            codes = []
            for arg in args:
                codes.append(call_llm(arg))
        else:
            codes = safe_run(len(args), call_llm, args, timeout = timeout)        
        # Compile
        args = [] 
        for tup, pred in zip(tups, codes):
            name, gt_asm, _, _, _, config = tup
            args.append([gt_asm, pred, config])
        compile_res = compile_codes(args, n_parallel)
        # Update
        new_tups, res = [], []
        for idx, pred in enumerate(codes):
            sample = compile_res[idx]
            pred_asm, dist = sample.asm, sample.dist
            name, gt_asm, old_asm, old, old_dist, config = tups[idx]
            if dist >= old_dist:
                dist = old_dist
                pred = old
                pred_asm = old_asm
            else:
                print([name, dist, dist - old_dist])
            new_tups.append([name, gt_asm, pred_asm, pred, dist, config])
            res.append((name, pred, pred_asm, dist))
        tups = new_tups
    return res 
