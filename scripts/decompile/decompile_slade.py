"""
decompile_slade.py — Run SLaDe's BART model on PDec benchmarks.

For each benchmark function:
  1. Obtain GAS assembly:
       - synthesis/human_eval: compile ref.c with gcc-12 (or clang-14) -S -O3
       - exebench: reuse stored angha_gcc_x86_O3 assembly from data.json
         (falls back to compiling synth_deps+func_def if not present)
  2. Tokenise as  <c> <mask:0> </c> <intel> <opt3> {asm} </opt> </intel>
  3. Run BartForConditionalGeneration.generate  (beam=5, nbest=5)
  4. Detokenise and save to  {bench_dir}/.decompile/{task_name}.c
     plus {task_name}.hypN.c alternates

After each benchmark, run its eval.py and print the metrics.

Usage:
    conda run -n slade python3 decompile_slade.py \\
        --benchmarks synthesis exebench human_eval \\
        --compiler gcc        \\   # gcc | clang
        --device cpu              # cpu | cuda

Compilers expected at:
    gcc:   /usr/bin/gcc-12   (or ../../scripts/cc/gcc/12/bin/gcc)
    clang: /usr/bin/clang-14 (or ../../scripts/cc/clang/14/bin/clang)
           install via:  sudo apt install clang-14
"""

import os
import sys
import re
import json
import shutil
import subprocess
import argparse
from typing import List
from tqdm import tqdm

import torch
from tokenizers import Tokenizer
from transformers import BartForConditionalGeneration

# ---------------------------------------------------------------------------
# Paths
# ---------------------------------------------------------------------------

_SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))

# (Paths block continues below; _SLADE_DIR defined after to avoid forward ref)


def _setup_psychec_path(slade_dir: str):
    """Add psychecgen and psychecsolver-exe directories to PATH, and make
    slade_module importable so dep_retriever.psychec() can be called."""
    psychec_dir = os.path.join(slade_dir, 'psychec')
    if os.path.isdir(psychec_dir):
        current = os.environ.get('PATH', '')
        if psychec_dir not in current:
            os.environ['PATH'] = psychec_dir + os.pathsep + current
    if slade_dir not in sys.path:
        sys.path.insert(0, slade_dir)


def _try_infer_types(pred: str) -> str:
    """
    Run SLaDe's PsycheC type inference on *pred* (the raw BART prediction).

    Returns the prediction prepended with any inferred typedef/macro
    declarations.  Falls back silently to *pred* unchanged on any failure.
    """
    try:
        from slade_module.dep_retriever import psychec
        success, deps, _err = psychec(pred, delete=True)
        if success and deps and deps.strip():
            return deps.strip() + '\n' + pred
    except BaseException:
        pass
    return pred


_REPO_ROOT  = os.path.abspath(os.path.join(_SCRIPT_DIR, '../..'))
_BENCH_ROOT = os.path.join(_REPO_ROOT, 'benchmarks')

# Default: slade artifact sits one level above the PDec repo.
# Override with --slade-dir on the command line.
_SLADE_DIR_DEFAULT = os.path.join(_REPO_ROOT, '../slade_artifact/slade_artifact_cgo24_second')

_MODEL_SUBPATH = 'output/export-new_train-2023-04-28-2313-1dff-748d-checkpoint_best'

# Compiler binaries — prefer repo-local symlinks, fall back to system ones
_GCC_CANDIDATES = [
    os.path.join(_REPO_ROOT, 'scripts/cc/gcc/12/bin/gcc'),
    '/usr/bin/gcc-12',
    'gcc-12',
]
_CLANG_CANDIDATES = [
    os.path.join(_REPO_ROOT, 'scripts/cc/clang/14/bin/clang'),
    '/usr/bin/clang-14',
    'clang-14',
]


def _find_binary(candidates):
    import shutil as _sh
    for c in candidates:
        if os.path.isabs(c):
            if os.path.isfile(c) or os.path.islink(c):
                return c
        else:
            found = _sh.which(c)
            if found:
                return found
    return None


# ---------------------------------------------------------------------------
# GAS assembly helpers  (mirrors slade_module/asm.py  GASCompiler logic)
# ---------------------------------------------------------------------------

def _gas_get_func_asm(all_asm: str, fname: str):
    """
    Extract function-level GAS assembly from the full -S output.
    Returns a cleaned func_asm string, or None if fname is not found.
    Mirrors GASCompiler._gas_get_func_asm_from_all_asm (x86 only).
    """
    preamble = [f'.globl {fname}', f'.type {fname}, @function']
    func_lines = []
    inside = False
    found  = False

    for line in all_asm.splitlines():
        if line.startswith(f'{fname}:'):
            inside = True
            found  = True
        if inside:
            func_lines.append(line)
        if inside and '.cfi_endproc' in line:
            inside = False

    if not found:
        return None

    raw = '\n'.join(preamble + func_lines)

    # Strip inline comments  (# …)
    stripped = []
    for line in raw.splitlines():
        without = line.split('#')[0]
        if without.split():
            stripped.append(without)

    return '\n'.join(stripped) + '\n'


def compile_to_gas(c_source: str, fname: str, compiler_bin: str):
    """
    Compile *c_source* with  <compiler_bin> -S -O3 -x c  and extract
    function *fname*.  Returns the func_asm string, or None on failure.
    """
    try:
        result = subprocess.run(
            [compiler_bin, '-S', '-O3', '-x', 'c', '-o', '/dev/stdout', '-'],
            input=c_source.encode(),
            capture_output=True,
            timeout=30,
        )
        if result.returncode != 0:
            return None
        all_asm = result.stdout.decode('utf-8', errors='replace')
        return _gas_get_func_asm(all_asm, fname)
    except Exception:
        return None


# ---------------------------------------------------------------------------
# SLaDe model wrapper
# ---------------------------------------------------------------------------

class SladeModel:
    """Thin wrapper around SLaDe's BART model for the opt3_c-c direction."""

    def __init__(self, model_path: str, device: str = 'cpu'):
        tok_path = os.path.join(model_path, 'tokenizer.json')
        print(f'  Loading tokenizer …')
        self.tokenizer = Tokenizer.from_file(tok_path)

        print(f'  Loading BART model …')
        self.model = (
            BartForConditionalGeneration
            .from_pretrained(model_path)
            .eval()
            .to(device)
        )
        self.device = device
        self.max_pos = self.model.config.max_position_embeddings

    def _tokenize(self, asm_text: str):
        template  = f'<c> <mask:0> </c> <intel> <opt3> {asm_text} </opt> </intel>'
        normalised = self.tokenizer.normalizer.normalize_str(template)
        return self.tokenizer.encode(normalised).ids

    def _detokenize(self, token_ids):
        detok = self.tokenizer.decode(token_ids, skip_special_tokens=False)
        detok = (detok
                 .replace('<eol> ', '\n').replace('<eol>', '\n')
                 .replace('<tab> ', '\t').replace('<tab>', '\t')
                 .replace('<pad>', '').replace('<s>', '').replace('</s>', ''))
        detok = re.sub(r'# (/\w+)*', '', detok)
        detok = (detok
                 .replace('0x ', '0x')
                 .replace(' #', '')
                 .replace('return', 'return ')
                 .replace('return  ', 'return '))
        detok = (detok
                 .replace('static', '')
                 .replace('inline', '')
                 .replace('__attribute__((used))', ''))
        detok = re.sub(r'# (/\w+)*', '', detok)
        return detok

    def predict(self, asm_text: str, num_beams: int = 5) -> List[str]:
        """Return up to *num_beams* predicted C strings for *asm_text*."""
        token_ids = self._tokenize(asm_text)
        if len(token_ids) > self.max_pos:
            return []
        batch = torch.tensor(token_ids).unsqueeze(0).to(self.device)
        with torch.no_grad():
            output = self.model.generate(
                batch,
                max_new_tokens=512,
                num_beams=num_beams,
                num_return_sequences=num_beams,
                early_stopping=True,
                length_penalty=1.0,
                min_length=1,
            )
        return [self._detokenize(row.cpu().tolist()) for row in output]


# ---------------------------------------------------------------------------
# Benchmark loaders
# Each yields  (task_name, fname, c_source_or_None, pre_asm_or_None)
# ---------------------------------------------------------------------------

def _load_synthesis(bench_dir: str):
    """synthesis data.json is a dict keyed by function name."""
    with open(os.path.join(bench_dir, 'data.json')) as f:
        data = json.load(f)
    for fname, entry in data.items():
        real_deps = entry.get('real_deps') or ''
        ref_c     = entry.get('ref.c', '')
        c_source  = (real_deps.rstrip() + '\n' + ref_c) if real_deps.strip() else ref_c
        yield fname, fname, c_source, None


def _load_exebench(bench_dir: str):
    """
    exebench data.json is a list.
    Reuse stored angha_gcc_x86_O3 assembly when available, otherwise compile.
    """
    with open(os.path.join(bench_dir, 'data.json')) as f:
        data = json.load(f)
    for entry in data:
        task_name   = entry['task_name']
        fname       = entry['fname']
        asm_targets = entry.get('asm', {}).get('target', [])
        asm_codes   = entry.get('asm', {}).get('code',   [])
        pre_asm = None
        for t, c in zip(asm_targets, asm_codes):
            if t == 'angha_gcc_x86_O3' and c:
                pre_asm = c
                break
        if pre_asm:
            yield task_name, fname, None, pre_asm
        else:
            synth_deps = entry.get('synth_deps') or ''
            func_def   = entry.get('func_def', '')
            c_source   = (synth_deps.rstrip() + '\n' + func_def) if synth_deps.strip() else func_def
            yield task_name, fname, c_source, None


def _load_exebench_real(bench_dir: str):
    """exebench_real data.json is a list; compile real_deps+func_def to GAS."""
    with open(os.path.join(bench_dir, 'data.json')) as f:
        data = json.load(f)
    for entry in data:
        task_name = entry['task_name']
        fname     = entry['fname']
        real_deps = entry.get('real_deps') or ''
        func_def  = entry.get('func_def', '')
        c_source  = (real_deps.rstrip() + '\n' + func_def) if real_deps.strip() else func_def
        yield task_name, fname, c_source, None


def _load_human_eval(bench_dir: str):
    """human_eval data.json is a list; function name is always func0."""
    with open(os.path.join(bench_dir, 'data.json')) as f:
        data = json.load(f)
    for entry in data:
        task_name = entry['task_name']
        func_name = entry.get('func_name') or 'func0'
        func_dep  = entry.get('func_dep') or ''
        func      = entry.get('func', '')
        c_source  = (func_dep.rstrip() + '\n' + func) if func_dep.strip() else func
        yield task_name, func_name, c_source, None


_LOADERS = {
    'synthesis':  _load_synthesis,
    'exebench':   _load_exebench,
    'exebench_real': _load_exebench_real,
    'human_eval': _load_human_eval,
}

# ---------------------------------------------------------------------------
# Decompile one benchmark
# ---------------------------------------------------------------------------

def decompile_benchmark(
    bench_name:   str,
    bench_dir:    str,
    model:        SladeModel,
    compiler_bin: str,
    num_beams:    int = 5,
):
    """
    Writes predictions to  {bench_dir}/.decompile_slade/  so existing
    PDec outputs in  .decompile/  are not overwritten.
    """
    loader = _LOADERS[bench_name]
    decompile_dir = os.path.join(bench_dir, '.decompile_slade')
    if os.path.exists(decompile_dir):
        shutil.rmtree(decompile_dir)
    os.makedirs(decompile_dir)

    items = list(loader(bench_dir))
    n_ok = n_asm_fail = n_model_fail = 0

    for task_name, fname, c_source, pre_asm in tqdm(items, desc=bench_name):
        # 1. Obtain GAS assembly
        if pre_asm is not None:
            asm = pre_asm
        else:
            asm = compile_to_gas(c_source, fname, compiler_bin)
            if asm is None:
                n_asm_fail += 1
                continue

        # 2. Predict
        preds = [p for p in model.predict(asm, num_beams=num_beams) if p.strip()]
        if not preds:
            n_model_fail += 1
            continue

        # 3. PsycheC type inference — infer missing typedef declarations
        preds = [_try_infer_types(pred) for pred in preds]

        # 4. Save
        for idx, pred in enumerate(preds):
            suffix = '' if idx == 0 else f'.hyp{idx}'
            fpath = os.path.join(decompile_dir, f'{task_name}{suffix}.c')
            with open(fpath, 'w') as f:
                f.write(pred)
        n_ok += 1

    total = len(items)
    print(
        f'[{bench_name}] generated {n_ok}/{total}  '
        f'(asm_fail={n_asm_fail}, model_fail={n_model_fail})'
    )


# ---------------------------------------------------------------------------
# Run eval.py
# Eval scripts read from .decompile/, so we temporarily symlink it to the
# slade output dir, run eval, then restore the original.
# ---------------------------------------------------------------------------

def run_eval(bench_dir: str, bench_name: str):
    eval_py = os.path.join(bench_dir, 'eval.py')
    if not os.path.exists(eval_py):
        print(f'  [warn] no eval.py found for {bench_name}')
        return

    # Make pdec importable from within eval.py
    pdec_python = os.path.join(_REPO_ROOT, 'python')
    env = os.environ.copy()
    existing = env.get('PYTHONPATH', '')
    env['PYTHONPATH'] = f'{pdec_python}:{existing}' if existing else pdec_python

    print(f'\n--- eval.py  [{bench_name}] ---')
    result = subprocess.run(
        [sys.executable, eval_py, '--model', 'slade'],
        cwd=bench_dir,
        capture_output=True,
        text=True,
        timeout=600,
        env=env,
    )
    print(result.stdout)
    if result.returncode != 0:
        print('[stderr]', result.stderr[-2000:])


# ---------------------------------------------------------------------------
# main
# ---------------------------------------------------------------------------

def main():
    parser = argparse.ArgumentParser(
        description='SLaDe (opt3_c-c) decompilation on PDec benchmarks'
    )
    parser.add_argument(
        '--benchmarks', nargs='+',
        default=['synthesis', 'exebench', 'human_eval'],
        choices=list(_LOADERS),
        help='Which benchmarks to run (default: all three)',
    )
    parser.add_argument(
        '--compiler', default='gcc', choices=['gcc', 'clang'],
        help='Compiler used to produce input GAS assembly (default: gcc)',
    )
    parser.add_argument(
        '--device', default=None,
        help='torch device: cpu / cuda / cuda:0 … (auto-detect if omitted)',
    )
    parser.add_argument(
        '--beam', type=int, default=5,
        help='Beam width for BART decoding (default: 5)',
    )
    parser.add_argument(
        '--no-eval', dest='run_eval', action='store_false', default=True,
        help='Skip running eval.py after decompilation',
    )
    parser.add_argument(
        '--slade-dir', default=_SLADE_DIR_DEFAULT,
        help='Path to slade_artifact_cgo24_second/ directory (default: ../slade_artifact/slade_artifact_cgo24_second relative to repo root)',
    )
    args = parser.parse_args()

    slade_dir  = os.path.abspath(args.slade_dir)
    model_path = os.path.join(slade_dir, _MODEL_SUBPATH)

    # Device
    if args.device is None:
        args.device = 'cuda' if torch.cuda.is_available() else 'cpu'
    print(f'Device: {args.device}')

    # Compiler binary
    compiler_bin = _find_binary(
        _GCC_CANDIDATES if args.compiler == 'gcc' else _CLANG_CANDIDATES
    )
    if compiler_bin is None:
        sys.exit(
            f'ERROR: {args.compiler} binary not found.\n'
            f'  gcc:   sudo apt install gcc-12\n'
            f'  clang: sudo apt install clang-14'
        )
    print(f'Compiler: {compiler_bin}')
    print(f'Model:    {model_path}')

    if not os.path.isdir(model_path):
        sys.exit(f'ERROR: model directory not found: {model_path}')

    # Set up PsycheC binaries on PATH and make slade_module importable
    _setup_psychec_path(slade_dir)
    print(f'PsycheC: {os.path.join(slade_dir, "psychec")}')

    # Load model once
    print('\nLoading SLaDe model …')
    model = SladeModel(model_path, device=args.device)
    print('Model loaded.\n')

    # Process each benchmark
    for bench_name in args.benchmarks:
        bench_dir = os.path.join(_BENCH_ROOT, bench_name)
        if not os.path.isdir(bench_dir):
            print(f'[warn] benchmark directory not found: {bench_dir}')
            continue

        print(f'\n{"="*60}')
        print(f'Benchmark: {bench_name}')
        print(f'{"="*60}')

        decompile_benchmark(bench_name, bench_dir, model, compiler_bin, num_beams=args.beam)

        if args.run_eval:
            run_eval(bench_dir, bench_name)


if __name__ == '__main__':
    main()
