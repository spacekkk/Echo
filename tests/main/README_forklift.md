# Forklift Decompiler — PDec Benchmark Runner

`decompile_forklift.py` runs the Forklift BART model over all four PDec
benchmarks and reports metrics.

---

## Results

### Model 1: clang O3 → LLVM IR Oz (`clang_opt3_ir_optz-ir_optz`)

Public HuggingFace model · Device: CUDA · Outputs: `.decompile_forklift/`
**beam=5, nbest=5** (top-5 hypotheses evaluated per task)

| Benchmark  | Total | Generated | Skipped | exe ratio | match ratio | avg dist |
|------------|------:|----------:|--------:|----------:|------------:|---------:|
| synthesis  |   112 |       100 |      12 |     45.5% |        8.9% |    0.137 |
| exebench   |   200 |       190 |      10 |     68.0% |       63.0% |    0.028 |
| exebench_real | 200 |       193 |       7 |     46.5% |       30.0% |    0.146 |
| human_eval |   164 |       146 |      18 |      7.9% |        4.9% |    0.271 |

### Model 2: clang O3 → LLVM IR O3 (`clang_opt3_ir_opt3-ir_opt3`)

Local model checkpoint · Device: CUDA · Outputs: `.decompile_forklift_clang_o3/`
**beam=5, nbest=5** (top-5 hypotheses evaluated per task)

| Benchmark  | Total | Generated | Skipped | exe ratio | match ratio | avg dist |
|------------|------:|----------:|--------:|----------:|------------:|---------:|
| synthesis  |   112 |       100 |      12 |     10.7% |        7.1% |    0.134 |
| exebench   |   200 |       190 |      10 |     68.5% |       63.5% |    0.040 |
| exebench_real | 200 |       192 |       8 |     45.5% |       31.5% |    0.133 |
| human_eval |   164 |       146 |      18 |      3.7% |        3.7% |    0.210 |

- **exe ratio** — fraction of *all* tasks passing the IO functional test (skips count as failures)
- **match ratio** — fraction of *all* tasks with exact assembly match against ground truth
- **avg dist** — mean normalised edit distance over successfully compiled tasks only,
  using the minimum distance across the top-5 hypotheses for each task
- All generation skips are model-side skips, usually token overflow (`asm_fail = 0`
  across all benchmarks)
- On exebench, almost all valid tasks are exact assembly matches. Non-matching compiled
  hypotheses are checked against all available ExeBench synthetic IO pairs after linking
  the LLVM object with both `synth_deps` and the per-test dummy functions.
- On exebench_real, compiled LLVM predictions are checked against the benchmark's
  `real_io_pairs` and compared to assembly rebuilt from the real-source context.
  The real-benchmark IO wrapper now resolves the C++ linker via an absolute path
  (`CXX` / `g++-12` / `g++` fallback) instead of relying on a bare `g++` token in
  worker subprocesses, so `exe ratio` now reflects real IO passes rather than
  collapsing to exact-match-only behavior.

### IR compile rates and failure analysis

Predictions were compiled with `clang -O3` to verify IR validity and produce assembly.
The table counts tasks with at least one successfully compiled hypothesis in the top-5.
The assembly output for successfully compiled predictions is syntactically correct x86-64.

| Benchmark | O3→Oz compiled | O3→O3 compiled | Top failure cause |
|-----------|:--------------:|:--------------:|:------------------|
| synthesis | 70 / 100 | 16 / 100 | forward reference, type mismatch |
| exebench | 158 / 190 | 164 / 190 | `expected token` (`@PLT` identifiers) |
| human_eval | 38 / 146 | 26 / 146 | forward reference, `expected token` |

**Three distinct IR error types:**

1. **`expected token` (`@PLT` identifier corruption)** — when the input assembly contains
   PLT calls (e.g. `callq SCC_InitChannel@SCC`), the model copies the `@SCC` suffix into
   the IR function name (`@SCC_InitChannel@SCC`), which is illegal in LLVM IR. Dominates
   exebench (real-world code with many external calls).

2. **`forward reference`** — the model generates basic blocks that reference labels before
   they are defined, producing invalid IR. Dominates synthesis and human_eval.

3. **`vector/scalar type mismatch`** — the model generates inconsistent vector ops
   (e.g. `<4 x i32>` where `i32` is expected). O3 IR has heavy SIMD vectorization,
   making this harder to get right; explains why O3→O3 compiles far fewer synthesis
   predictions (11 vs 56 for O3→Oz).

### Remaining Gaps

The ExeBench numbers are now in the same range as the paper, but still not identical.
The remaining differences are mostly benchmark/evaluator details:

**1. Different ExeBench slice:** The paper reports x86 ExeBench on the first 512 test
functions. This runner evaluates PDec's 200 ExeBench tasks, all of which are within that
first-512 set, but it is still a smaller filtered subset.

**2. Model-side skips:** Functions whose tokenized input or expected target exceeds the
BART limit are skipped by Forklift's evaluator. With stored HF ExeBench input, both
ExeBench runs skip 10/200 tasks.

**3. Malformed IR (eval compilation failure):** See IR compile rate table above.
The three error categories (PLT identifiers, forward references, type mismatches)
account for nearly all compile failures across both models.

**4. LLVM module-context linking:** ExeBench IO requires the synthetic context
(`synth_deps`) plus per-test dummy functions when linking LLVM IR predictions. The
Forklift IO path now includes both. A few stored reference IR functions still expose
module-scope constants such as `switch.table.*` that can fail when only function-level IR
is linked, so this harness can still undercount some non-exact hypotheses.

**O3 vs Oz:** With stored ExeBench assembly input, O3→O3 and O3→Oz are close on
ExeBench (68.5% vs 68.0% IO). On synthesis and human_eval the O3→Oz model is better —
O3 IR uses heavier vectorization which the model reproduces with more type errors,
collapsing the compile rate.

### Skipped functions

**synthesis (12 skipped):**
`fact`, `fact_fact`, `matadd`, `matmul_sca`, `matsub`, `mem_move`,
`min_so_far_subtracted`, `multiply_min_diff`, `n_m_prod`,
`sum_of_lists_multiplied_after_dividing_by_three`, `triangle_prod`, `vmul`

**exebench, both stored-HF-input runs (10 skipped):**

| Task      | Function                           |
|-----------|------------------------------------|
| task_18   | `CopyFullFullStructuralElement`    |
| task_55   | `stb__sha1`                        |
| task_88   | `mp_input_set_mouse_pos_artificial`|
| task_121  | `mneRRA`                           |
| task_147  | `saa7164_api_configure_port_vbi`   |
| task_150  | `viqe_set_modes`                   |
| task_161  | `usdhi6_clk_set`                   |
| task_166  | `mlx4_cq_fill_pfns`                |
| task_187  | `Display`                          |
| task_194  | `c2c_add_stats`                    |

**exebench_real, public O3→Oz run (7 skipped):**
`task_18`, `task_53`, `task_56`, `task_112`, `task_137`, `task_159`, `task_181`

**exebench_real, local O3→O3 run (8 skipped):**
`task_18`, `task_53`, `task_56`, `task_65`, `task_112`, `task_137`, `task_159`,
`task_181`

**human_eval (18 skipped):**
`task_10`, `task_19`, `task_27`, `task_32`, `task_37`, `task_44`, `task_50`,
`task_81`, `task_88`, `task_105`, `task_110`, `task_119`, `task_120`,
`task_141`, `task_145`, `task_147`, `task_148`, `task_160`

---

## How it works

```
For each benchmark:
│
├─ 1. Load data.json
│       synthesis  → compile ref.c + real_deps with clang -O3 → x86 asm
│       exebench   → reuse stored HF angha_clang_x86_O3 assembly
│       exebench_real → compile real_deps + func_def with clang -O3 → x86 asm
│       human_eval → compile func_dep + func with clang -O3 → x86 asm
│
├─ 2. Tokenise via Forklift's evaluator/data processor
│       Model 1 direction: clang_opt3_ir_optz-ir_optz  (O3 asm → IR Oz)
│       Model 2 direction: clang_opt3_ir_opt3-ir_opt3  (O3 asm → IR O3)
│       Skip if token count > 2048 (BART hard limit)
│       ExeBench HF rows rename angha_* asm keys to real_* because Evaluator
│       defaults to asm_key="real"
│
├─ 3. BART inference
│       BartForConditionalGeneration.generate(max_new_tokens=2048)
│       Output: LLVM IR (typed-pointer style, compatible with LLVM ≤14)
│
└─ 4. Save to benchmarks/<name>/.decompile_{suffix}/<task_name>.ll
       plus <task_name>.hyp1.ll ... <task_name>.hyp4.ll when present.
       Run eval.py --model <suffix>; eval.py performs top-5 scoring.
```

| Compiler flag | Output suffix | eval model name |
|---------------|---------------|-----------------|
| `--compiler clang` | `.decompile_forklift/` | `forklift` |
| `--compiler clang_o3` | `.decompile_forklift_clang_o3/` | `forklift_clang_o3` |

---

## Setup

### 1. Forklift repo

Clone the Forklift repository one level above PDec (or point `--forklift-dir` to it):

```bash
git clone https://github.com/jordiae/forklift ../forklift
```

### 2. Conda environment

```bash
conda create -n forklift python=3.9
conda activate forklift
pip install torch==2.1.0 --extra-index-url https://download.pytorch.org/whl/cu118
pip install "numpy<2" "transformers==4.35.2" tokenizers huggingface_hub tqdm
pip install "datasets==2.15.0" zstandard
pip install lm_dataformat
pip install -e ../forklift
```

---

## Running

**Model 1 — clang O3 → IR Oz (public HuggingFace model):**
```bash
conda run -n forklift python3 tests/main/decompile_forklift.py \
    --benchmarks synthesis exebench exebench_real human_eval \
    --compiler clang \
    --device cuda
```

**Model 2 — clang O3 → IR O3 (local checkpoint):**
```bash
conda run -n forklift python3 tests/main/decompile_forklift.py \
    --benchmarks synthesis exebench exebench_real human_eval \
    --compiler clang_o3 \
    --model-path ../forklift/models/export-clang_opt3_ir_opt3-ir_opt3_new_new_train-2023-12-01-1039-6cc4-6d5a-checkpoint_best \
    --device cuda
```

| Flag | Default | Description |
|------|---------|-------------|
| `--benchmarks` | all four | Space-separated subset |
| `--forklift-dir` | `../forklift` | Path to the forklift repo root |
| `--compiler` | `clang` | `clang` (O3→Oz HF), `clang_o3` (O3→O3 local), `gcc` (provide `--model-path`) |
| `--model-path` | HF model ID | Local path or HuggingFace ID for the model |
| `--device` | auto | `cpu` / `cuda` / `cuda:0` |
| `--no-eval` | off | Skip eval.py after decompilation |
