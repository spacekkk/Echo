import os
from dataclasses import asdict, dataclass
from typing import List
from tokenizers import Tokenizer
from transformers import BartForConditionalGeneration
from torch.nn.utils.rnn import pad_sequence
from .par_data import DP
from typing import Optional
import torch
import time
from huggingface_hub import hf_hub_download

DIRECTION = 'clang_opt3_ir_optz-ir_optz'

MODELS = {'clang_opt3_ir_optz-ir_optz': 'jordiae/clang_opt3_ir_optz-ir_optz-2024-01-15-0959-e1bf-bc2b'
          }
@dataclass
class Config:
    hf_model_path: str
    pairs: List[str]
    beam: int = 5
    nbest: int = 1
    early_stopping: bool = True
    length_penalty: float = 1.0
    min_length: int = 1
    max_new_tokens: int = 2048
    is_exebench_backend = True
    asm_key = 'real'

    def to_dict(self):
        return asdict(self)


class Forklift:
    def __init__(self):
        s = time.time()
        self.config = Config(hf_model_path=MODELS[DIRECTION], pairs=[DIRECTION])
        try:
            tok_file = hf_hub_download(
                repo_id=self.config.hf_model_path,
                filename="tokenizer.json"
            )
            tok = Tokenizer.from_file(tok_file)
        except:
            from huggingface_hub import HfFileSystem
            fs = HfFileSystem()
            tok = Tokenizer.from_str(fs.open(os.path.join(self.config.hf_model_path, 'tokenizer.json'), 'r').read())
        self.device = "cuda:0"
        self.model = BartForConditionalGeneration.from_pretrained(self.config.hf_model_path).eval().to(self.device)
        self.dp = DP(tok)
        print("Forklift Initialization Time : ", time.time() - s)
    
    def postprocess(self, code):
        code = code.replace("</ir>", "")
        return code
    
    
    def predict(self, asm: str, partial_ir: str,
                     pair: str = 'opt3_ir_optz-ir_optz',
                     nbest = 5):
        self.config.nbest = nbest
        tokenized_source, tokenized_target = self.dp.tokenize(asm, partial_ir, pair, ids=True)
        seq_len = self.model.config.max_position_embeddings
        tokenized_source = torch.LongTensor(tokenized_source).to(self.device)[:seq_len].unsqueeze(0)
        tokenized_target = torch.LongTensor(tokenized_target).to(self.device)[:seq_len].unsqueeze(0)
        s = time.time()
        output = self.model.generate(tokenized_source,
                                    decoder_input_ids= tokenized_target,
                                    max_new_tokens=self.config.max_new_tokens,
                                    num_beams=self.config.beam, num_return_sequences=self.config.nbest,
                                    early_stopping=self.config.early_stopping,
                                    length_penalty=self.config.length_penalty, min_length=self.config.min_length,
                                    )
        e = time.time()
        print("time ", e - s)
        output = output.view(self.config.nbest, -1).cpu()
        detokenized = []
        for i in range(self.config.nbest):
            code = self.dp.detokenize(output[i,:].tolist())
            detokenized.append(self.postprocess(code))
        return detokenized