from transformers import AutoTokenizer, AutoModelForCausalLM
import torch
import re

class PDecModel:
    def __init__(self):
        # Modify this
        self.model_path = '/home/jun/work/super/models/pdec-1.3b_sft_p'
        self.tokenizer = AutoTokenizer.from_pretrained(self.model_path)
        self.model = AutoModelForCausalLM.from_pretrained(self.model_path,
                                torch_dtype=torch.bfloat16).cuda()
        self.max_new_tokens = 2048
    
    def postprosess_code(self, code: str):
        try:
            flags = re.findall(r"<FLAG_S>(.*?)<FLAG_E>", code, flags=re.S)[0] 
            code = re.findall(r"<CODE_S>(.*?)<CODE_E>", code, flags=re.S)[0] 
            return "//" + flags + "\n" + code
        except:
            return ""

    def predict(self, inp: str, n_samples: int = 5):
        before = f"# This is the assembly code:\n"#prompt
        after = "\n# What is the source code?\n"#prompt
        prompt = before + inp.strip() + after
        inputs = self.tokenizer(prompt, return_tensors="pt").to(self.model.device)
        try:
            with torch.no_grad():
                outputs = self.model.generate(**inputs,
                     max_new_tokens=self.max_new_tokens,
                         do_sample=True,
                         temperature=1,
                         top_p=0.95,
                         pad_token_id=self.tokenizer.eos_token_id,
                         num_return_sequences=n_samples)
        except Exception as ex:
            print("Generation error:", ex)
            return [""] * n_samples
        codes = [self.tokenizer.decode(x[len(inputs['input_ids'][0]):-1]) for x in outputs]
        del outputs
        return [self.postprosess_code(code) for code in codes]
