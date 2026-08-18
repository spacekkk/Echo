#!/usr/bin/env bash

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
model_dir="$(cd -- "${script_dir}/../../models" && pwd)"

launch_v2_server=false
if [[ "${1:-}" == "--launch-v2-server" ]]; then
    launch_v2_server=true
elif [[ $# -ne 0 ]]; then
    echo "usage: $0 [--launch-v2-server]" >&2
    exit 2
fi

cd "${script_dir}"
mkdir -p log

if [[ "${launch_v2_server}" == true ]]; then
    (
        cd "${model_dir}"
        sbatch --nodelist=r8l40-a07 \
            slurm.sh llm4dec-1.3b-v1.5 8 8192
    )
fi

# (1) Known config: Phase 1 = 10, Phase 2/3 = 0.
# (3) shares the same PDec GPU server with this job.
sbatch run_pdec_converge_slurm.sh \
    10.200.198.55:8000 10 0 1

# (3) Unknown config: Phase 1 = 40.
sbatch run_pdec_converge_slurm.sh \
    10.200.198.55:8000 40 0 0

# (4) Unknown config: Phase 1 = 10, Phase 2 = 30.
sbatch run_pdec_converge_slurm.sh \
    10.200.80.14:8000 10 30 0

# (5) Unknown config: Phase 1 = 20, Phase 2 = 20.
sbatch run_pdec_converge_slurm.sh \
    10.200.80.16:8000 20 20 0

# (6) Unknown config: Phase 1 = 30, Phase 2 = 10.
sbatch run_pdec_converge_slurm.sh \
    10.200.80.20:8000 30 10 0

# (2) Known config: LLM4Dec 6.7B-v1.5 and 1.3B-v1.5,
# temperature = 1 and rounds = 10.
sbatch run_llm4dec_converge_slurm.sh
