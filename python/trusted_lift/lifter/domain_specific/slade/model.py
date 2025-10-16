import os
import re
import json
import math
import torch
from tqdm import tqdm
from typing import List
from dataclasses import asdict, dataclass
from tokenizers import Tokenizer
from transformers import BartForConditionalGeneration


class SladeModel:
    def __init__(self, device = "cuda:0"):
        self.model_path = os.path.abspath(__file__).replace("model.py", "") +\
                         "checkpoints/export-new_train-2023-04-28-2313-1dff-748d-checkpoint_best/"
        self.tokenizer = Tokenizer.from_file(os.path.join(self.model_path, 'tokenizer.json'))
        self.device = device
        self.model = BartForConditionalGeneration.from_pretrained(self.model_path).eval()
        self.model = self.model.to(self.device)

    def tokenize_opt3_to_c(self, one_sample: str):
        one_sample = f"<c> <mask:0> </c> <intel> <opt3> {one_sample} </opt> </intel>"
        return self.tokenizer.encode(self.tokenizer.normalizer.normalize_str(one_sample)).ids
    
    def tokenize_partial(self, partial: str):
        one_sample = f"{partial}"
        return self.tokenizer.encode(self.tokenizer.normalizer.normalize_str(one_sample)).ids


    def detokenize(self, one_sample, remove_mask=True):
        detok = self.tokenizer.decode(one_sample, skip_special_tokens=False)
        detok = detok.replace('<eol> ', '\n').replace('<eol>', '\n').replace('<tab> ', '\t').replace('<tab>', '\t')
        if remove_mask:
            detok = detok.replace(
            '<mask:0>', '')
        detok = detok.replace('<pad>', '').replace('<s>', '').replace('</s>', '')
        detok = re.sub('# (/\w+)*', '', detok)
        detok = detok.replace('0x ', '0x').replace(' #', '').replace('return', 'return ').replace('return  ', 'return ')
        detok = detok.replace('static', '').replace('inline', '')
        detok = re.sub('# (/\w+)*', '', detok)
        detok = detok.replace('__attribute__((used))', '')
        return detok
    
    def preprocess_asm(self, asm: str):
        lines = asm.split("\n")
        fname = lines[0].replace("\t","")
        pre_asm = ".globl %s\n.type %s. @function\n"
        asm = "\n".join(lines[1:])
        asm = asm.replace("LBB_start", "\t.cfi_startproc")
        asm += "\n\t.cfi_endproc\n\n"
        asm = pre_asm + asm
        return asm, fname


    def predict(self, asm: str, partial_code: str="", ntimes:int = 10):
        asm, fname = self.preprocess_asm(asm)
        tokenized_src = self.tokenize_opt3_to_c(asm)
     #  partial_code = """
     #  """
        print(partial_code)
        tokenized_tgt = self.tokenize_partial(partial_code)
        print(tokenized_tgt)
        self.model.config.num_beams = 10
        seq_len = self.model.config.max_position_embeddings
        tokenized_src = torch.LongTensor(tokenized_src).to(self.device)[:seq_len].unsqueeze(0)
        tokenized_tgt = torch.LongTensor(tokenized_tgt).to(self.device)[:seq_len].unsqueeze(0)
        output = self.model.generate(
                                    tokenized_src,
                                  # decoder_input_ids=tokenized_tgt,
                                    max_new_tokens=1024,

                                    # Do beam search
                                    num_beams = 10,

                                    # Do sampling instead of beam search
                                  # do_sample=True,
                                  # top_p=0.9,
                                  # top_k=50,
                                  # temperature=0.5,

                                    num_return_sequences = ntimes,
                                    length_penalty = 1,
                                    min_length = 1,
                                )
        hyps = []
        output = output.view(ntimes, -1).cpu()
        detokenized = []
        for i in range(ntimes):
            code = self.detokenize(output[i,:].tolist())
            code = code.replace("ss ", fname)
            detokenized.append(code)
        return detokenized