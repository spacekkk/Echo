# SLaDe Decompiler — PDec Benchmark Runner

`decompile_slade.py` runs the SLaDe BART model over all four PDec
benchmarks and reports metrics.

---

## Results

Compiler: gcc-12 -O3 · Device: CUDA (RTX A6000) · Beam width: 5 ·
Return sequences: 5 · PsycheC: enabled

| Benchmark  | Total | Generated | Hypotheses | Eval compiled | Model skips | exe ratio | match ratio | avg dist |
|------------|------:|----------:|-----------:|--------------:|------------:|----------:|------------:|---------:|
| synthesis  |   112 |        89 |        445 |            87 |          23 |     42.9% |       34.8% |    0.147 |
| exebench   |   200 |       186 |        930 |           176 |          14 |     58.5% |       57.5% |    0.071 |
| exebench_real | 200 |       122 |        610 |           113 |          18 |     28.0% |       26.5% |    0.151 |
| human_eval |   164 |        98 |        490 |            54 |          66 |      8.5% |        5.5% |    0.317 |

- **exe ratio** — fraction of *all* tasks passing the IO functional test (skips count as failures)
- **match ratio** — fraction of *all* tasks with exact assembly match against ground truth
- **avg dist** — mean normalised edit distance over evaluated (non-skipped) tasks only
- **Generated** counts benchmark functions with at least one non-empty SLaDe hypothesis
- **Hypotheses** counts saved top-5 files (`.c` plus `.hyp1.c` ... `.hyp4.c`)
- **Eval compiled** counts functions where at least one hypothesis compiled far enough for the eval script to score it
- **Model skips** counts token-limit drops (`model_fail`); on `exebench_real` there are
  also 60 assembly-preprocessing failures before generation (`asm_fail`)
- `exebench_real` additionally needs benchmark-side reference objects for disassembly;
  on this machine 199/200 build successfully, with `task_126` failing during the
  reference-binary preprocessing step.
- After fixing the shared `g++`/C++ linker resolution in the real ExeBench wrapper,
  SLaDe's `exebench_real` functional score moved slightly above exact-match
  (`28.0%` exe vs `26.5%` match), confirming that IO tests are now running there too.

### Paper/artifact alignment

This runner now matches the key SLaDe artifact choices for x86 O3:

- BART decoding uses beam width 5 and saves all 5 returned hypotheses.
- Eval scripts try all saved hypotheses and accept the first exact assembly match or IO-correct hypothesis.
- ExeBench Slade IO uses the first 10 synthetic IO tests, matching the artifact's `n_tests = 10`.
- ExeBench Slade predictions are compiled with the original `synth_deps` context, as in the artifact.
- ExeBench-real uses the benchmark's `real_io_pairs` and `real_deps`; this is a PDec
  extension rather than a paper/artifact benchmark.

The ExeBench number is now directionally consistent with the paper's x86 O3
result. It is not a direct paper reproduction because this repo evaluates the
local 200-function PDec ExeBench subset, while the paper/artifact reports over
4,000 ExeBench functions.

### Skipped functions

Most skips are due to the BART model's 1024-token input limit. On
`exebench_real`, the missing set also includes assembly-preprocessing failures
before the prompt ever reaches the model.

**synthesis (23 skipped):**
`binary_mul_sum`, `count_odds`, `dag_src`, `elementwise_sum_of_negated_sum_and_max`,
`even_after_div_three`, `gemv`, `ger`, `lerp`, `matadd`, `matinit`, `matmul`,
`matmul_sca`, `matscal`, `matsub`, `mem_cpy`, `mem_move`, `min_so_far_subtracted`,
`multiply_min_diff`, `norm`, `reverse`, `subtract_of_min_reverse`,
`sum_of_lists_multiplied_after_dividing_by_three`, `w_vec`

**exebench (14 skipped):**

| Task     | Function                          |
|----------|-----------------------------------|
| task_1   | `Map68_SyncMirror`                |
| task_55  | `stb__sha1`                       |
| task_56  | `Op1838`                          |
| task_81  | `test_pmodel`                     |
| task_84  | `blQuatTransform`                 |
| task_85  | `Op9cf8`                          |
| task_88  | `mp_input_set_mouse_pos_artificial`|
| task_121 | `mneRRA`                          |
| task_147 | `saa7164_api_configure_port_vbi`  |
| task_150 | `viqe_set_modes`                  |
| task_161 | `usdhi6_clk_set`                  |
| task_178 | `move_up`                         |
| task_187 | `Display`                         |
| task_188 | `kalmanFilterY`                   |

**exebench_real (78 not generated = 60 asm-preprocess failures + 18 token-limit skips):**
`task_0`, `task_4`, `task_6`, `task_8`, `task_14`, `task_18`, `task_24`, `task_26`,
`task_28`, `task_31`, `task_32`, `task_35`, `task_36`, `task_37`, `task_39`, `task_45`,
`task_53`, `task_54`, `task_56`, `task_60`, `task_62`, `task_63`, `task_64`, `task_65`,
`task_67`, `task_74`, `task_76`, `task_77`, `task_79`, `task_82`, `task_86`, `task_88`,
`task_89`, `task_90`, `task_93`, `task_94`, `task_96`, `task_97`, `task_98`, `task_104`,
`task_105`, `task_106`, `task_107`, `task_108`, `task_111`, `task_112`, `task_114`,
`task_116`, `task_118`, `task_120`, `task_126`, `task_129`, `task_130`, `task_134`,
`task_135`, `task_136`, `task_137`, `task_144`, `task_149`, `task_151`, `task_154`,
`task_156`, `task_159`, `task_160`, `task_162`, `task_165`, `task_167`, `task_169`,
`task_180`, `task_181`, `task_187`, `task_188`, `task_191`, `task_193`, `task_195`,
`task_196`, `task_198`, `task_199`

**human_eval (66 skipped):**
`task_1`, `task_4`, `task_5`, `task_8`, `task_10`, `task_11`, `task_15`, `task_17`,
`task_19`, `task_21`, `task_22`, `task_26`, `task_27`, `task_32`, `task_33`, `task_34`,
`task_37`, `task_38`, `task_50`, `task_54`, `task_57`, `task_58`, `task_67`, `task_70`,
`task_73`, `task_79`, `task_81`, `task_84`, `task_86`, `task_87`, `task_88`, `task_93`,
`task_95`, `task_101`, `task_104`, `task_105`, `task_109`, `task_110`, `task_112`,
`task_113`, `task_115`, `task_117`, `task_119`, `task_120`, `task_121`, `task_123`,
`task_124`, `task_125`, `task_129`, `task_135`, `task_137`, `task_140`, `task_141`,
`task_143`, `task_144`, `task_145`, `task_147`, `task_148`, `task_149`, `task_152`,
`task_154`, `task_156`, `task_158`, `task_160`, `task_161`, `task_162`

---

## How it works

```
For each benchmark:
│
├─ 1. Load data.json
│       synthesis  → compile ref.c + real_deps with gcc-12 -S -O3 → GAS asm
│       exebench   → reuse stored angha_gcc_x86_O3 asm (falls back to compiling)
│       exebench_real → compile real_deps + func_def with gcc-12 -S -O3 → GAS asm
│       human_eval → compile func_dep + func with gcc-12 -S -O3 → GAS asm
│
├─ 2. Tokenise
│       Template: <c> <mask:0> </c> <intel> <opt3> {asm} </opt> </intel>
│       Skip if token count > 1024 (BART hard limit)
│
├─ 3. BART inference
│       BartForConditionalGeneration.generate(beam=5, num_return_sequences=5,
│                                             max_new_tokens=512)
│       Detokenise: <eol>→\n, <tab>→\t, strip special tokens
│
├─ 4. PsycheC type inference
│       Infers missing typedef/macro declarations for undefined types
│       Prepends them to each hypothesis; falls back silently on failure
│
└─ 5. Save to benchmarks/<name>/.decompile_slade/<task_name>.c
       and .hyp1.c ... .hyp4.c
       Run eval.py --model slade
```

Outputs go to `.decompile_slade/` so they don't overwrite PDec's own `.decompile/`.

---

## Setup

### 1. SLaDe artifact

Download the SLaDe CGO 2024 artifact and place (or point `--slade-dir` to)
`slade_artifact_cgo24_second/`. The script expects it at
`../slade_artifact/slade_artifact_cgo24_second` relative to the PDec repo root
by default.

### 2. System packages

```bash
sudo apt install gcc-12 cmake g++ haskell-stack
```

### 3. Build PsycheC (one-time)

PsycheC infers missing `typedef` declarations in BART output. Two binaries are needed.

**`psychecgen` (C++):**
```bash
cd <slade_artifact_cgo24_second>/
git clone https://github.com/jordiae/psychec
cd psychec && git checkout original

# Fix for gcc-12: add `#include <cstddef>` after line 1 of frontend/Symbols.cpp

mkdir build && cd build && cmake .. && make && cd ..
cp build/psychecgen .
```

**`psychecsolver-exe` (Haskell):**
```bash
cd psychec/solver

# Edit stack.yaml: change `resolver: lts-5.1` → `resolver: lts-21.0`
# Add `import Prelude hiding ((<>))` at the top of:
#   src/Utils/Pretty.hs
#   src/Solver/Unification.hs

stack install --local-bin-path ../
```

**One patch to the shipped Python wrapper** — in `psychec/cnippet/PsycheCFacade.py`,
`solve_constraints` method, remove the `'--'` from the solver command:
```python
# before: cmd = [_SOLVER, '--', '-i', ...]
# after:  cmd = [_SOLVER, '-i', ...]
```

---

## Running

```bash
python3 tests/main/decompile_slade.py \
    --benchmarks synthesis exebench exebench_real human_eval \
    --device cuda
```

| Flag | Default | Description |
|------|---------|-------------|
| `--benchmarks` | all four | Space-separated subset |
| `--slade-dir` | `../slade_artifact/slade_artifact_cgo24_second` | Path to SLaDe artifact |
| `--compiler` | `gcc` | `gcc` or `clang` |
| `--device` | auto | `cpu` / `cuda` / `cuda:0` |
| `--beam` | `5` | BART beam width |
| `--no-eval` | off | Skip eval.py after decompilation |
