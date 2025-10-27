from transformers import AutoTokenizer, AutoModelForCausalLM
import torch


class LLM4DecModel:
    def __init__(self, pseudo: bool = True):
        if pseudo:
            # Download with  huggingface-cli download LLM4Binary/llm4decompile-1.3b-v2 first
            self.model_path = 'LLM4Binary/llm4decompile-1.3b-v2'  # V2 Model
        else:
            # Download with  huggingface-cli download LLM4Binary/llm4decompile-1.3b-v1.6 first
            self.model_path = 'LLM4Binary/llm4decompile-1.3b-v1.6'  # V1.6 Model
        self.tokenizer = AutoTokenizer.from_pretrained(self.model_path)
        self.model = AutoModelForCausalLM.from_pretrained(self.model_path,
                                torch_dtype=torch.bfloat16).cuda()
        self.max_new_tokens = 2048
    
    def postprosess_code(self, code: str):
        code = code.replace("<｜end▁of▁sentence｜>", "")
        return code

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
