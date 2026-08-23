"""
decompile_forklift.py — Run Forklift on Echo benchmarks.

Forklift lifts x86 Clang O3 assembly to LLVM IR (Oz).  For each benchmark
function this script:
  1. Takes the preserved C input from the benchmark's .source directory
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
    python scripts/decompile/decompile_forklift.py \\
        --benchmarks synthesis exebench human_eval \\
        --compiler clang \\
        --device cuda
"""

import os
import sys
import json
import math
import re
import shutil
import subprocess
import argparse
from concurrent.futures import ThreadPoolExecutor

from tqdm import tqdm

# ---------------------------------------------------------------------------
# Paths
# ---------------------------------------------------------------------------

_SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
_REPO_ROOT   = os.path.abspath(os.path.join(_SCRIPT_DIR, '../..'))
_BENCH_ROOT  = os.path.join(_REPO_ROOT, 'benchmarks')

# Keep the minimal upstream runtime and checkpoint together under models/.
_FORKLIFT_DIR_DEFAULT = os.path.join(_REPO_ROOT, 'models', 'forklift')
_FORKLIFT_MODEL_DEFAULT = os.path.join(
    _FORKLIFT_DIR_DEFAULT,
    'checkpoint',
)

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
    'clang':    _FORKLIFT_MODEL_DEFAULT,
    'gcc':      None,  # supply via --model-path when received from authors
    'clang_o3': None,  # supply via --model-path
}

# ---------------------------------------------------------------------------
# Benchmark loaders — yield (task_name, fname, func_def, deps)
# ---------------------------------------------------------------------------

def _load_source(bench_dir, task_name):
    filename = f'{task_name}.c'
    source_dir = os.path.join(bench_dir, '.source')
    if not os.path.isdir(source_dir):
        source_dir = os.path.join(bench_dir, '.c')
    path = os.path.join(source_dir, filename)
    with open(path, encoding='utf-8') as f:
        return f.read()

def _load_synthesis(bench_dir):
    with open(os.path.join(bench_dir, 'data.json')) as f:
        data = json.load(f)
    for task_name in data:
        yield task_name, 'func0', _load_source(bench_dir, task_name), ''


def _load_exebench(bench_dir):
    with open(os.path.join(bench_dir, 'data.json')) as f:
        data = json.load(f)
    for entry in data:
        task_name = entry['task_name']
        yield task_name, 'func0', _load_source(bench_dir, task_name), ''


def _load_exebench_real(bench_dir):
    with open(os.path.join(bench_dir, 'data.json')) as f:
        data = json.load(f)
    for entry in data:
        task_name = entry['task_name']
        fname     = 'func0'
        func_def  = _load_source(bench_dir, task_name)
        deps      = ''
        yield task_name, fname, func_def, deps


def _load_human_eval(bench_dir):
    with open(os.path.join(bench_dir, 'data.json')) as f:
        data = json.load(f)
    for entry in data:
        task_name = entry['task_name']
        yield task_name, 'func0', _load_source(bench_dir, task_name), ''


_LOADERS = {
    'synthesis':  _load_synthesis,
    'exebench':   _load_exebench,
    'exebench_real': _load_exebench_real,
    'human_eval': _load_human_eval,
}

# ---------------------------------------------------------------------------
# Decompile one benchmark
# ---------------------------------------------------------------------------

def decompile_benchmark(bench_name, bench_dir, evaluators, direction,
                        compilers_keys, num_beams=5, batch_size=8,
                        output_suffix='forklift'):
    """
    Runs Forklift over every function in bench_name and writes .ll predictions
    to {bench_dir}/.decompile_{output_suffix}/.
    """
    from forklift.utils import InferenceDataset

    if not isinstance(evaluators, (list, tuple)):
        evaluators = [evaluators]
    if not evaluators:
        raise ValueError('at least one Forklift evaluator is required')

    loader       = _LOADERS[bench_name]
    decompile_dir = os.path.join(bench_dir, f'.decompile_{output_suffix}')
    if os.path.exists(decompile_dir):
        shutil.rmtree(decompile_dir)
    os.makedirs(decompile_dir)

    items = list(loader(bench_dir))
    n_ok = n_asm_fail = n_model_fail = 0
    prepared = []

    # Compilation is CPU-side preparation.  Keep the resulting rows so model
    # generation can run in real batches instead of one task at a time.
    for item in tqdm(items, desc=f'{bench_name} prepare'):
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

        prepared.append((task_name, rows[0]))

    # Padding and autoregressive beam decoding are governed by the longest
    # member of a batch.  Length bucketing avoids mixing tiny functions with
    # near-limit functions.  Restrict this behavior to exebench for now.
    if bench_name == 'exebench':
        prepared.sort(
            key=lambda item: evaluators[0].input_length(item[1], direction)
        )

    first_failure_reported = False

    def predict_chunk(chunk, evaluator):
        """Predict a chunk, splitting it on failure (including CUDA OOM)."""
        nonlocal first_failure_reported
        try:
            return evaluator.predict_batch(
                [(row, direction) for _, row in chunk]
            )
        except Exception as exc:
            if len(chunk) > 1:
                midpoint = len(chunk) // 2
                return (
                    predict_chunk(chunk[:midpoint], evaluator)
                    + predict_chunk(chunk[midpoint:], evaluator)
                )
            if not first_failure_reported:
                print(
                    f'[forklift] first inference failure for {chunk[0][0]}: '
                    f'{type(exc).__name__}: {exc}',
                    file=sys.stderr,
                )
                first_failure_reported = True
            return [None]

    # 2. Batched Forklift generation.
    num_devices = len(evaluators)
    per_device_batch_size = max(1, math.ceil(batch_size / num_devices))
    wave_size = per_device_batch_size * num_devices
    print(
        f'[forklift] inference devices={num_devices}, '
        f'total_batch={batch_size}, per_device_batch={per_device_batch_size}'
    )

    progress = tqdm(total=len(prepared), desc=f'{bench_name} infer')
    executor = ThreadPoolExecutor(max_workers=num_devices)
    for wave_start in range(0, len(prepared), wave_size):
        wave = prepared[wave_start:wave_start + wave_size]
        jobs = []
        for device_index, evaluator in enumerate(evaluators):
            start = device_index * per_device_batch_size
            chunk = wave[start:start + per_device_batch_size]
            if chunk:
                jobs.append((
                    chunk,
                    executor.submit(predict_chunk, chunk, evaluator),
                ))

        for chunk, future in jobs:
            predictions = future.result()
            for (task_name, _), hyps in zip(chunk, predictions):
                if not hyps or not hyps[0].strip():
                    n_model_fail += 1
                    continue

                # Save every returned hypothesis. eval.py performs paper-style
                # top-k selection using compilation and IO tests.
                n_written = 0
                for hyp_idx, hyp in enumerate(hyps):
                    if not hyp.strip():
                        continue
                    suffix = '' if hyp_idx == 0 else f'.hyp{hyp_idx}'
                    ll_path = os.path.join(
                        decompile_dir, f'{task_name}{suffix}.ll'
                    )
                    with open(ll_path, 'w') as f:
                        f.write(hyp)
                    n_written += 1

                if n_written:
                    n_ok += 1
                else:
                    n_model_fail += 1
            progress.update(len(chunk))
    executor.shutdown()
    progress.close()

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

    echo_python = os.path.join(_REPO_ROOT, 'python')
    env = os.environ.copy()
    existing = env.get('PYTHONPATH', '')
    env['PYTHONPATH'] = f'{echo_python}:{existing}' if existing else echo_python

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
        description='Forklift (assembly → LLVM IR) decompilation on Echo benchmarks'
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
        '--batch-size', type=int, default=8,
        help='Number of programs decoded together (default: 8)',
    )
    parser.add_argument(
        '--no-eval', dest='run_eval', action='store_false', default=True,
        help='Skip running eval.py after decompilation',
    )
    parser.add_argument(
        '--forklift-dir', default=_FORKLIFT_DIR_DEFAULT,
        help='Path to the Forklift runtime (default: models/forklift)',
    )
    args = parser.parse_args()
    if args.batch_size < 1:
        parser.error('--batch-size must be at least 1')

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
    if args.device == 'cuda':
        visible_devices = torch.cuda.device_count()
        slurm_devices = os.environ.get('SLURM_GPUS_ON_NODE')
        slurm_device_match = re.match(r'\d+', slurm_devices or '')
        allocated_devices = (
            int(slurm_device_match.group())
            if slurm_device_match else visible_devices
        )
        num_devices = min(visible_devices, allocated_devices, args.batch_size)
        print(
            f'CUDA devices       : visible={visible_devices}, '
            f'Slurm={slurm_devices!r}, using={num_devices}'
        )
        device_names = [f'cuda:{index}' for index in range(num_devices)]
    else:
        device_names = [args.device]

    evaluators = []
    for device_name in device_names:
        evaluator = Evaluator(config)
        evaluator.model = evaluator.model.to(device_name)
        evaluators.append(evaluator)
        print(f'  loaded model on {device_name}')
    print('Models loaded.\n')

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
            bench_name, bench_dir, evaluators, direction, compilers_keys,
            num_beams=args.beam, batch_size=args.batch_size,
            output_suffix=output_suffix,
        )

        if args.run_eval:
            run_eval(bench_dir, bench_name, model_name=model_name)


if __name__ == '__main__':
    main()
