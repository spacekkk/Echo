import argparse
import os
import re

from echo.configs import config_from_environment
from echo.decompiler import Decompiler
from echo.disassembler import collect_benchmark_tasks
from echo.llm_query import OfficialLLMModel
from echo.utils import reset_directory


def _record_tag(value):
    return re.sub(r"[^A-Za-z0-9_.-]+", "_", value)


def build_paths(
    bench,
    provider,
    model,
    init_repeat,
    init_rounds,
    repair_repeat,
    repair_rounds,
):
    os.makedirs("records", exist_ok=True)
    tag = f"{provider}-{_record_tag(model)}"
    prefix = (
        f"records/{bench}_{tag}_"
        f"{init_repeat}_{init_rounds}"
    )
    nd_json = f"{prefix}_nd.json"
    repair_json = (
        f"{prefix}_{repair_repeat}_{repair_rounds}_repair.json"
    )
    synth_json = (
        f"{prefix}_{repair_repeat}_{repair_rounds}_"
        "repair_synth.json"
    )
    return nd_json, repair_json, synth_json


def parse_args(argv=None):
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "-b",
        "--bench",
        default="human_eval",
    )
    parser.add_argument(
        "-n",
        "--model",
        default="gpt-5.6-luna",
    )
    parser.add_argument(
        "--provider",
        choices=["openai", "deepseek"],
        default="openai",
    )
    parser.add_argument(
        "--base-url",
        default=None,
        help="Optional OpenAI-compatible API base URL override.",
    )
    parser.add_argument("--init-repeat", type=int, default=1)
    parser.add_argument("--init-rounds", type=int, default=1)
    parser.add_argument("--repair-repeat", type=int, default=1)
    parser.add_argument("--repair-rounds", type=int, default=0)
    parser.add_argument("-k", "--topk", type=int, default=2)
    parser.add_argument("-j", "--jobs", type=int, default=None)
    parser.add_argument("--api-workers", type=int, default=32)
    parser.add_argument("--disasm-chunksize", type=int, default=1)
    parser.add_argument("--limit", type=int, default=0)
    parser.add_argument("--synth-max-steps", type=int, default=200)
    parser.add_argument("--synth-timeout", type=int, default=60)
    parser.add_argument("--synth-seed", type=int, default=1234)
    config_group = parser.add_mutually_exclusive_group()
    config_group.add_argument(
        "--known-configs",
        dest="known_configs",
        action="store_true",
        default=True,
        help="Use DEFAULT_CC/DEFAULT_CC_FLAG (default).",
    )
    config_group.add_argument(
        "--unknown-configs",
        dest="known_configs",
        action="store_false",
        help=(
            "Ask the LLM to infer a supported compiler and flag "
            "combination for each prediction."
        ),
    )
    return parser.parse_args(argv)


def main(argv=None):
    args = parse_args(argv)
    if args.limit < 0:
        raise ValueError("--limit must be zero or greater")
    print(args)

    bench_dir, task_names, asms = collect_benchmark_tasks(
        args.bench,
        num_workers=args.jobs,
        disasm_chunksize=args.disasm_chunksize,
        limit=args.limit,
    )
    decompile_path = os.path.join(bench_dir, ".decompile")

    _, repair_json, _ = build_paths(
        bench=args.bench,
        provider=args.provider,
        model=args.model,
        init_repeat=args.init_repeat,
        init_rounds=args.init_rounds,
        repair_repeat=args.repair_repeat,
        repair_rounds=args.repair_rounds,
    )
    config = None
    if args.known_configs:
        config, default_cc, default_cc_flag, default_cc_flags = (
            config_from_environment()
        )
        print(f"[config] DEFAULT_CC      = {default_cc}")
        print(f"[config] DEFAULT_CC_FLAG = {default_cc_flag}")
        print(f"[config] parsed flags    = {default_cc_flags}")
    else:
        print("[config] unknown; inferred per prediction")
    llm = OfficialLLMModel(
        model_name=args.model,
        provider=args.provider,
        base_url=args.base_url,
        max_workers=args.api_workers,
    )
    decompiler = Decompiler(
        server=None,
        model_name=args.model,
        model=llm,
    )
    decompiler.set_tasks(task_names, asms, config=config)

    decompiler.apply_refinement_pipeline(
        initial_rounds=args.init_rounds,
        rule_neural_rounds=0,
        llm_rounds=args.repair_rounds,
        initial_repeats=args.init_repeat,
        neural_repair_repeats=0,
        llm_repair_repeats=args.repair_repeat,
        topk=args.topk,
        initial_model=llm,
        llm_model=llm,
        initial_is_llm=True,
        num_workers=args.jobs,
        rule_max_steps=args.synth_max_steps,
        rule_timeout_s=args.synth_timeout,
        seed=args.synth_seed,
    )
    decompiler.export_records_json(repair_json)

    reset_directory(decompile_path)
    decompiler.dump_best_to_decompile(decompile_path)

    print(
        f"Saved to {decompile_path}, run python eval.py under "
        f"{bench_dir} for evaluation."
    )


if __name__ == "__main__":
    main()
