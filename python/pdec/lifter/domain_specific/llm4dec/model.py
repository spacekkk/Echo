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
            self.model_path = '/nfs_global/S/bijun/models/llm4dec_1.3b'  # V1.6 Model
          # self.model_path = '/nfs_global/S/bijun/models/llm4dec_6.7b'  # V1.6 Model
        self.tokenizer = AutoTokenizer.from_pretrained(self.model_path)
        self.model = AutoModelForCausalLM.from_pretrained(self.model_path,
                                torch_dtype=torch.bfloat16).cuda()
        self.max_new_tokens = 2048
    
    def predict(self, inp: str, n_samples: int = 1, max_return: int = 5):
        before = f"# This is the assembly code:\n"#prompt
        after = "\n# What is the source code?\n"#prompt
        prompt = before + inp.strip() + after
        inputs = self.tokenizer(prompt, return_tensors="pt").to(self.model.device)
        if n_samples % max_return == 0:
            n_repeat = n_samples // max_return
        else:
            n_repeat = n_samples // max_return + 1
        res = []
        for i in range(n_repeat):
            start = i * max_return
            sample_num = min(n_samples - start, max_return)
            try:
                with torch.no_grad():
                    outputs = self.model.generate(**inputs,
                            max_new_tokens=self.max_new_tokens,
                            do_sample=True,
                            temperature=1,
                            top_p=0.95,
                            num_return_sequences=sample_num)
            except Exception as ex:
                print("Generation error:", ex)
                res += [""] * sample_num
                continue
            codes = [self.tokenizer.decode(x[len(inputs['input_ids'][0]):-1]) for x in outputs]
            del outputs
            res += codes
        return res 
