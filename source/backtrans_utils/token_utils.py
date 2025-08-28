from glob import glob
import os
import json
from huggingface_hub import HfFileSystem
from tokenizers import Tokenizer
from .par_data import DP
from typing import List


def get_forklift_tokenizer(hf_path, pair):
    fs = HfFileSystem(token=False)
    tok = Tokenizer.from_str(fs.open(os.path.join(hf_path, 'tokenizer.json'), 'r').read())
    data_processor = DP(tokenizer=tok)

    def forklift_tokenize(s: str) -> List[str]:
        tokenized = data_processor.tokenize(source=s, target=None, pair=pair, ids=False, no_tokenize=False, opt3_legacy=False, also_target=False)
        return tokenized

    def forklift_detokenize(t: List[str]) -> str:
        # The tokenizer ignores trailing whitespace. This is fine (and intended) for the general case.
        # But for multiple masks/holes, it's a problem, we se undo it.
        starts_with_space = t[0].startswith('▁')
        detok = data_processor.detokenize(t, one_sample_is_token_ids=False, remove_mask=False)
        if starts_with_space:
            detok = ' ' + detok
        return detok
    return forklift_tokenize, forklift_detokenize


def read(path):
    try:
        name = glob(os.path.join(path, 'eval_results_*'))[0].split('eval_results_')[1].split('.')[0]
    except:
        print('Error reading', path)
        return None
    dirname = path
    with open(glob(os.path.join(dirname, 'new_eval_config*'))[0], 'r') as f:
        config = json.load(f)

    print(config)
    return config
