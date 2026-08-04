"""
decompile_forklift.py — Run Forklift on PDec benchmarks.

Forklift lifts x86 Clang O3 assembly to LLVM IR (Oz).  For each benchmark
function this script:
  1. Takes C source + deps from data.json
  2. Compiles to Clang O3 x86 assembly internally via InferenceDataset
  3. Runs the Forklift BART model → LLVM IR at Oz
  4. Saves .ll files to {bench_dir}/.decompile_forklift/
  5. Runs eval.py --model forklift

Two compiler variants are supported:
  clang  (default)  — publicly available HuggingFace model
                       jordiae/clang_opt3_ir_optz-ir_optz-...
  gcc               — GCC-compiled assembly → LLVM IR model
                       (not yet public; provide path via --model-path)

Usage:
    conda run -n forklift python3 tests/main/decompile_forklift.py \\
        --benchmarks synthesis exebench human_eval \\
        --compiler clang \\
        --device cuda
"""

import os
import sys
import json
import shutil
import subprocess
import argparse

from tqdm import tqdm

# ---------------------------------------------------------------------------
# Paths
# ---------------------------------------------------------------------------

_SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
_REPO_ROOT   = os.path.abspath(os.path.join(_SCRIPT_DIR, '../..'))
_BENCH_ROOT  = os.path.join(_REPO_ROOT, 'benchmarks')

# Default: forklift repo sits one level above the PDec repo.
# Override with --forklift-dir on the command line.
_FORKLIFT_DIR_DEFAULT = os.path.join(_REPO_ROOT, '../forklift')

# ---------------------------------------------------------------------------
# Model / direction config per compiler variant
# ---------------------------------------------------------------------------

_DIRECTIONS = {
    'clang':    'clang_opt3_ir_optz-ir_optz',
    # GCC: source = gcc x86 O3 asm, target = clang IR Oz
    'gcc':      'opt3_ir_optz-ir_optz',
    # clang O3 → IR O3 (same optimisation level on both sides)
    'clang_o3': 'clang_opt3_ir_opt3-ir_opt3',
}

# Which compiler keys InferenceDataset should use when pre-compiling C source
_COMPILERS_KEYS = {
    'clang':    ['clang_ir_Oz', 'clang_x86_O3'],
    'gcc':      ['gcc_x86_O3', 'clang_ir_Oz'],
    'clang_o3': ['clang_ir_O3', 'clang_x86_O3'],
}

# Public HuggingFace model IDs (gcc model not yet released publicly)
_HF_MODELS = {
    'clang':    'jordiae/clang_opt3_ir_optz-ir_optz-2024-01-15-0959-e1bf-bc2b',
    'gcc':      None,  # supply via --model-path when received from authors
    'clang_o3': None,  # supply via --model-path
}

# ---------------------------------------------------------------------------
# Benchmark loaders — yield (task_name, fname, func_def, deps)
# ---------------------------------------------------------------------------

def _load_synthesis(bench_dir):
    with open(os.path.join(bench_dir, 'data.json')) as f:
        data = json.load(f)
    for fname, entry in data.items():
        deps     = entry.get('real_deps') or ''
        func_def = entry.get('ref.c', '')
        yield fname, fname, func_def, deps


def _load_exebench(bench_dir):
    with open(os.path.join(bench_dir, 'data.json')) as f:
        data = json.load(f)

    # PDec's local ExeBench snapshot only stores GCC assembly.  Forklift's
    # paper/HF benchmark stores the Clang O3 input assembly and Clang IR
    # targets in the `clang` revision, so use those rows directly for the
    # model input instead of recompiling locally.
    hf_rows = {}
    try:
        from datasets import load_dataset
        wanted = {(entry['path'], entry['fname']) for entry in data}
        ds = load_dataset(
            'jordiae/exebench',
            split='test_synth',
            revision='clang',
            subsets=['test_synth'],
            streaming=True,
        )
        for idx, row in enumerate(ds):
            if idx >= 512 or len(hf_rows) == len(wanted):
                break
            key = (row.get('path'), row.get('fname'))
            if key in wanted:
                renamed_targets = []
                renamed_codes = []
                for target, code in zip(row['asm']['target'], row['asm']['code']):
                    if target.startswith('angha_'):
                        target = 'real_' + target[len('angha_'):]
                    renamed_targets.append(target)
                    renamed_codes.append(code)
                row = dict(row)
                row['asm'] = {'target': renamed_targets, 'code': renamed_codes}
                hf_rows[key] = row
    except BaseException as exc:
        print(f'[warn] failed to load Forklift HF ExeBench rows; '
              f'falling back to local recompilation: {exc}')

    for entry in data:
        task_name = entry['task_name']
        fname     = entry['fname']
        func_def  = entry.get('func_def', '')
        deps      = entry.get('synth_deps') or ''
        model_row = hf_rows.get((entry.get('path'), fname))
        yield task_name, fname, func_def, deps, model_row


def _load_exebench_real(bench_dir):
    with open(os.path.join(bench_dir, 'data.json')) as f:
        data = json.load(f)
    for entry in data:
        task_name = entry['task_name']
        fname     = entry['fname']
        func_def  = entry.get('func_def', '')
        deps      = entry.get('real_deps') or ''
        yield task_name, fname, func_def, deps


def _load_human_eval(bench_dir):
    with open(os.path.join(bench_dir, 'data.json')) as f:
        data = json.load(f)
    for entry in data:
        task_name = entry['task_name']
        fname     = entry.get('func_name') or 'func0'
        func      = entry.get('func', '')
        func_dep  = entry.get('func_dep') or ''
        yield task_name, fname, func, func_dep


_LOADERS = {
    'synthesis':  _load_synthesis,
    'exebench':   _load_exebench,
    'exebench_real': _load_exebench_real,
    'human_eval': _load_human_eval,
}

# ---------------------------------------------------------------------------
# Decompile one benchmark
# ---------------------------------------------------------------------------

def decompile_benchmark(bench_name, bench_dir, evaluator, direction,
                        compilers_keys, num_beams=5, output_suffix='forklift'):
    """
    Runs Forklift over every function in bench_name and writes .ll predictions
    to {bench_dir}/.decompile_{output_suffix}/.
    """
    from forklift.utils import InferenceDataset

    loader       = _LOADERS[bench_name]
    decompile_dir = os.path.join(bench_dir, f'.decompile_{output_suffix}')
    if os.path.exists(decompile_dir):
        shutil.rmtree(decompile_dir)
    os.makedirs(decompile_dir)

    items = list(loader(bench_dir))
    n_ok = n_asm_fail = n_model_fail = 0

    for item in tqdm(items, desc=bench_name):
        if len(item) == 5:
            task_name, fname, func_def, deps, model_row = item
        else:
            task_name, fname, func_def, deps = item
            model_row = None

        sample = dict(func_def=func_def, deps=deps, fname=fname)

        # 1. Compile C source to assembly (internally via Clang/GCC)
        if model_row is not None:
            rows = [model_row]
        else:
            try:
                rows = list(InferenceDataset([sample], compilers_keys=compilers_keys))
            except BaseException:
                n_asm_fail += 1
                continue

            if not rows:
                n_asm_fail += 1
                continue

        # 2. Run Forklift model
        try:
            preds = evaluator.predict_batch([(rows[0], direction)])
        except BaseException:
            n_model_fail += 1
            continue

        hyps = preds[0] if (preds and preds[0]) else []
        if not hyps or not hyps[0].strip():
            n_model_fail += 1
            continue

        # 3. Save every returned hypothesis.  eval.py performs the paper-style
        #    top-k selection using compilation and IO tests.
        n_written = 0
        for hyp_idx, hyp in enumerate(hyps):
            if not hyp.strip():
                continue
            suffix = '' if hyp_idx == 0 else f'.hyp{hyp_idx}'
            ll_path = os.path.join(decompile_dir, f'{task_name}{suffix}.ll')
            with open(ll_path, 'w') as f:
                f.write(hyp)
            n_written += 1

        if n_written == 0:
            n_model_fail += 1
            continue

        n_ok += 1

    total = len(items)
    print(
        f'[{bench_name}] generated {n_ok}/{total}  '
        f'(asm_fail={n_asm_fail}, model_fail={n_model_fail})'
    )

# ---------------------------------------------------------------------------
# Run eval.py
# ---------------------------------------------------------------------------

def run_eval(bench_dir, bench_name, model_name='forklift'):
    eval_py = os.path.join(bench_dir, 'eval.py')
    if not os.path.exists(eval_py):
        print(f'  [warn] no eval.py found for {bench_name}')
        return

    pdec_python = os.path.join(_REPO_ROOT, 'python')
    env = os.environ.copy()
    existing = env.get('PYTHONPATH', '')
    env['PYTHONPATH'] = f'{pdec_python}:{existing}' if existing else pdec_python

    print(f'\n--- eval.py  [{bench_name}] ---')
    result = subprocess.run(
        [sys.executable, eval_py, '--model', model_name],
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
        description='Forklift (assembly → LLVM IR) decompilation on PDec benchmarks'
    )
    parser.add_argument(
        '--benchmarks', nargs='+',
        default=['synthesis', 'exebench', 'human_eval'],
        choices=list(_LOADERS),
        help='Which benchmarks to run (default: all three)',
    )
    parser.add_argument(
        '--compiler', default='clang', choices=['clang', 'gcc', 'clang_o3'],
        help='Compiler variant: clang (default, HF O3→Oz), clang_o3 (O3→O3, provide --model-path), gcc (provide --model-path)',
    )
    parser.add_argument(
        '--model-path', default=None,
        help='Local path or HuggingFace ID for the model. '
             'Defaults to the public Clang HF model.',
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
        '--forklift-dir', default=_FORKLIFT_DIR_DEFAULT,
        help='Path to the forklift repo root '
             '(default: ../forklift relative to PDec root)',
    )
    args = parser.parse_args()

    # Make forklift package importable
    forklift_dir = os.path.abspath(args.forklift_dir)
    if not os.path.isdir(forklift_dir):
        sys.exit(f'ERROR: forklift directory not found: {forklift_dir}\n'
                 f'  Set --forklift-dir to the forklift repo root.')
    if forklift_dir not in sys.path:
        sys.path.insert(0, forklift_dir)

    import torch
    from forklift.evaluator import Evaluator, Config as ForkliftConfig

    # Device
    if args.device is None:
        args.device = 'cuda' if torch.cuda.is_available() else 'cpu'
    print(f'Device: {args.device}')

    direction     = _DIRECTIONS[args.compiler]
    compilers_keys = _COMPILERS_KEYS[args.compiler]

    model_path = args.model_path or _HF_MODELS[args.compiler]
    if model_path is None:
        sys.exit(
            f'ERROR: no model path for --compiler {args.compiler}.\n'
            f'  Provide --model-path pointing to the model checkpoint.'
        )

    print(f'Compiler variant : {args.compiler}  ({direction})')
    print(f'Model            : {model_path}')

    # Load model
    print('\nLoading Forklift model …')
    config = ForkliftConfig(
        hf_model_path=model_path,
        pairs=[direction],
        beam=args.beam,
        nbest=args.beam,
    )
    evaluator = Evaluator(config)
    evaluator.model = evaluator.model.to(args.device)
    print('Model loaded.\n')

    # Output dir suffix and eval model name derive from compiler variant
    output_suffix = 'forklift' if args.compiler == 'clang' else f'forklift_{args.compiler}'
    model_name    = output_suffix  # used as --model flag for eval.py

    # Process each benchmark
    for bench_name in args.benchmarks:
        bench_dir = os.path.join(_BENCH_ROOT, bench_name)
        if not os.path.isdir(bench_dir):
            print(f'[warn] benchmark directory not found: {bench_dir}')
            continue

        print(f'\n{"="*60}')
        print(f'Benchmark: {bench_name}')
        print(f'{"="*60}')

        decompile_benchmark(
            bench_name, bench_dir, evaluator, direction, compilers_keys,
            num_beams=args.beam, output_suffix=output_suffix,
        )

        if args.run_eval:
            run_eval(bench_dir, bench_name, model_name=model_name)


if __name__ == '__main__':
    main()
