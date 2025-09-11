
def lift_prompt(asm, lang_spec):
    prompt =f"""
You are an expert in assembly and {lang_spec}.
With each input assembly, you should lift it to an equivallent {lang_spec} program.
The program should be easy to read and cannot contain any target-specific intrinsics!

=============== Input ASM Start ===============
{asm}
=============== Input IR End =================
    """
    return prompt

def requirements(lang_spec):
    prompt = f"""
Note that:
1. The output program should in the following format:
```{lang_spec}
(Your code here)
```\n
2. Do not explain your code, use comments in your code instead.
3. Do not include any target specific intrinsics, make the code portable.
"""
    return prompt



def fix_syntax_prompt(error: str, gt_asm: str, pred_code: str, lang_spec: str):
    prompt = f"""
You are an expert in assembly and {lang_spec}.
With each input assembly, you should lift it to an equivallent {lang_spec} program.

=============== Input ASM to be decompiled ===============
{gt_asm}

Your previous output code is as follows:
=============== Previous {lang_spec} generated ===============
{pred_code}

The compilation error is as follows:
=============== Non-matching location ==========
{location_info}

Please help me correct the error and return the complete {lang_spec} program.

{requirements(lang_spec)}
"""
    return prompt

def fix_semantic_prompt(location_info: str, gt_asm: str,
                        pred_code: str, pred_asm: str, lang_spec: str):
    prompt = f"""
You are an expert in assembly and {lang_spec}.
With each input assembly, you should lift it to an equivallent {lang_spec} program.

=============== Input ASM to be decompiled ===============
{gt_asm}

Your previous output code is as follows:
=============== Previous {lang_spec} generated ===============
{pred_code}

I have compiled your generated code and the assembly is :
=============== Previous ASM compiled from {lang_spec} ===============
{pred_asm}

The compiled assembly does not match the input assembly.
The first non-matching position is as follows:
=============== Non-matching location ==========
{location_info}

Please help me correct the error and return the complete {lang_spec} program.

{requirements(lang_spec)}
"""
    return prompt