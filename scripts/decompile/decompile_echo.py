import os
import logging
import warnings
import argparse

logging.disable(logging.INFO)
warnings.simplefilter(action="ignore", category=FutureWarning)

from echo.disassembler import collect_benchmark_tasks
from echo.decompiler import Decompiler
from echo.configs import config_from_environment
from echo.llm_query import OfficialLLMModel
from echo.utils import reset_directory


# Decompile
ND_MODEL_NAME = "echo-1.3b"
ND_SERVER = os.environ.get("ECHO_MODEL_SERVER", "http://localhost:8000")

def main(argv=None):
    parser = argparse.ArgumentParser(
        description=(
            "Echo pipeline: initial decompile, rule+neural rounds, then "
            "rule+neural+LLM rounds."
        )
    )
    parser.add_argument("-b", "--bench", required=True)
    parser.add_argument("--limit", type=int, default=0)
    parser.add_argument("--phase-1-rounds", type=int, default=10)
    parser.add_argument("--phase-2-rounds", type=int, default=10)
    parser.add_argument("--phase-3-rounds", type=int, default=5)
    parser.add_argument("-k", "--topk", type=int, default=5)
    parser.add_argument("-j", "--jobs", type=int, default=None)
    parser.add_argument("--server", default=ND_SERVER)
    parser.add_argument("--llm-model", default="gpt-5.6-luna")
    parser.add_argument("--llm-workers", type=int, default=30)
    resume_group = parser.add_mutually_exclusive_group()
    resume_group.add_argument(
        "--phase-2-from",
        metavar="JSON",
        help="Resume at Phase 2 from a Phase-1 records JSON.",
    )
    resume_group.add_argument(
        "--phase-3-from",
        metavar="JSON",
        help="Resume at Phase 3 from a Phase-2 records JSON.",
    )

    config_group = parser.add_mutually_exclusive_group()
    config_group.add_argument(
        "--known-configs",
        dest="known_configs",
        action="store_true",
        default=False,
        help="Use DEFAULT_CC/DEFAULT_CC_FLAG (default).",
    )

    parser.add_argument("--rule-steps", type=int, default=16)
    parser.add_argument("--rule-timeout", type=int, default=10)
    parser.add_argument("--seed", type=int, default=1234)

    args = parser.parse_args(argv)
    if args.limit < 0:
        parser.error("--limit must be zero or greater")
    if args.topk <= 0:
        parser.error("--topk must be greater than zero")

    repeat = 10
    if repeat % args.topk:
        parser.error(f"--topk must divide the default repeat ({repeat})")
    neural_repeat = repeat // args.topk
    print(args)

    start_phase = 1
    resume_json = None
    if args.phase_2_from:
        start_phase = 2
        resume_json = args.phase_2_from
    elif args.phase_3_from:
        start_phase = 3
        resume_json = args.phase_3_from
    if resume_json and not os.path.isfile(resume_json):
        parser.error(f"checkpoint JSON does not exist: {resume_json}")

    if resume_json:
        bench_dir = f"../../benchmarks/{args.bench}"
        task_names = asms = None
        config = None
        print(f"[config] restoring per-task configs from {resume_json}")
    else:
        bench_dir, task_names, asms = collect_benchmark_tasks(
            args.bench,
            num_workers=args.jobs,
            limit=args.limit,
        )
        config, cc, cc_flag, _ = config_from_environment()
        print(
            f"[config] {cc} {cc_flag}"
            if args.known_configs
            else "[config] unknown"
        )

    llm = None
    if args.phase_3_rounds > 0:
        llm = OfficialLLMModel(
            model_name=args.llm_model,
            max_workers=args.llm_workers,
        )
    decompiler = Decompiler(
        server=args.server,
        model_name=ND_MODEL_NAME,
    )
    if not resume_json:
        decompiler.set_tasks(
            task_names,
            asms,
            config=config if args.known_configs else None,
        )
    os.makedirs("records", exist_ok=True)
    output_prefix = (
        f"records/{args.bench}_{ND_MODEL_NAME}_pipeline_"
        f"{args.phase_1_rounds}_{args.phase_2_rounds}_"
        f"{args.phase_3_rounds}"
    )
    phase_json_paths = {
        phase: f"{output_prefix}.phase_{phase}.json"
        for phase in range(start_phase, 4)
    }
    decompiler.apply_refinement_pipeline(
        initial_rounds=args.phase_1_rounds,
        rule_neural_rounds=args.phase_2_rounds,
        llm_rounds=args.phase_3_rounds,
        initial_repeats=repeat,
        neural_repair_repeats=neural_repeat,
        llm_repair_repeats=1,
        topk=args.topk,
        neural_model=decompiler.model,
        llm_model=llm,
        initial_model=decompiler.model,
        num_workers=args.jobs,
        rule_max_steps=args.rule_steps,
        rule_timeout_s=args.rule_timeout,
        seed=args.seed,
        start_phase=start_phase,
        resume_json=resume_json,
        resume_limit=args.limit,
        phase_json_paths=phase_json_paths,
    )

    output_json = phase_json_paths[3]
    decompile_path = os.path.join(bench_dir, ".decompile")
    reset_directory(decompile_path)
    decompiler.dump_best_to_decompile(decompile_path)

    print(
        f"Saved records to {output_json} and code to {decompile_path}; "
        f"run python eval.py under {bench_dir} "
        "for evaluation."
    )


if __name__ == "__main__":
    main()
