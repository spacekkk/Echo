#!/bin/bash
# ============================================
# 🚀 Ray 分布式训练启动脚本（最终稳定版）
# by 鲸鲸 ❤️ 2025-11-01
# ============================================

export WANDB_MODE=offline

# Slurm may export AMD visibility variables even on NVIDIA nodes.  Ray workers
# receive CUDA_VISIBLE_DEVICES automatically, so these must be removed before
# the Ray head/raylet starts and snapshots its environment.
unset ROCR_VISIBLE_DEVICES
unset HIP_VISIBLE_DEVICES

# Keep Slurm's full allocation visible and let verl select the physical GPU
# from Ray's accelerator ID.  This avoids Ray's CUDA remapping interacting
# badly with FSDP on nodes configured with exclusive-process compute mode.
export RAY_EXPERIMENTAL_NOSET_CUDA_VISIBLE_DEVICES=1
echo "[INFO] Ray GPU mapping mode: NOSET; CUDA_VISIBLE_DEVICES=${CUDA_VISIBLE_DEVICES:-<unset>}"

echo "[INFO] GPU allocation before Ray startup:"
nvidia-smi --query-gpu=index,uuid,compute_mode,memory.used --format=csv,noheader
IFS=',' read -ra allocated_gpus <<< "${CUDA_VISIBLE_DEVICES:-}"
for allocated_gpu in "${allocated_gpus[@]}"; do
    CUDA_VISIBLE_DEVICES="$allocated_gpu" python -c \
        'import os, torch; torch.cuda.set_device(0); print("[GPU CHECK]", os.environ["CUDA_VISIBLE_DEVICES"], torch.cuda.get_device_name(0))' \
        || { echo "[ERROR] Allocated GPU $allocated_gpu is not CUDA-accessible"; exit 1; }
done

# -------- 系统资源限制 --------
ulimit -l unlimited
ulimit -v unlimited
ulimit -n 65535
ulimit -u 4125556

# -------- PyTorch / NCCL / Hydra 环境 --------
export TORCH_NCCL_ASYNC_ERROR_HANDLING=1
export NCCL_DEBUG=INFO
export NCCL_TIMEOUT=120
export HYDRA_FULL_ERROR=1
export PYTHONUNBUFFERED=TRUE
export VLLM_USE_V1=1

# -------- Ray 环境变量 --------
export RAY_record_ref_creation_sites=1
export RAY_IGNORE_UNHANDLED_ERRORS=0
export MASTER_PORT=6379
export DASHBOARD_PORT=8265
export RAY_START_TIMEOUT=180

# -------- 检查并自动检测 MASTER_ADDR --------
if [ -z "$MASTER_ADDR" ]; then
    echo "[WARN] MASTER_ADDR not set, auto-detecting local IP..."
    MASTER_ADDR=$(hostname -I | awk '{print $1}')
    if [ -z "$MASTER_ADDR" ]; then
        echo "[ERROR] Unable to determine MASTER_ADDR, please set it manually!"
        exit 1
    fi
    echo "[INFO] Using auto-detected MASTER_ADDR: $MASTER_ADDR"
fi

# -------- 清理 MASTER_ADDR 中的端口信息 --------
if [[ "$MASTER_ADDR" == *":"* ]]; then
    echo "[WARN] MASTER_ADDR contains port info, cleaning..."
    MASTER_ADDR=$(echo "$MASTER_ADDR" | cut -d':' -f1)
    echo "[INFO] Cleaned MASTER_ADDR: $MASTER_ADDR"
fi

# -------- 使用 /tmp 路径 --------
export RAY_TEMP_DIR="/tmp/ray_bj/${SLURM_JOBID:-$$}"
mkdir -p "$RAY_TEMP_DIR"
chmod 777 "$RAY_TEMP_DIR"
echo "[INFO] Using Ray temp dir: $RAY_TEMP_DIR"

# -------- 解析 Master IP --------
MASTER_IP=$([[ $MASTER_ADDR =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]] && echo "$MASTER_ADDR" || getent hosts "$MASTER_ADDR" | awk '{print $1}')
if [ -z "$MASTER_IP" ]; then
    echo "[ERROR] Cannot resolve IP for MASTER_ADDR=$MASTER_ADDR"
    exit 1
fi

IP_LIST=$(hostname -I)

echo "[INFO] IP list: $IP_LIST"
echo "[INFO] MASTER_ADDR: $MASTER_ADDR"
echo "[INFO] MASTER_IP: $MASTER_IP"
echo "[INFO] MASTER_PORT: $MASTER_PORT"
echo "[INFO] DASHBOARD_PORT: $DASHBOARD_PORT"

# ============================================
# 🧠 启动 Master 节点
# ============================================
if [[ $IP_LIST == *"$MASTER_IP"* ]]; then
    echo "[MASTER] Starting Ray Head Node..."
    ray start --head \
              --node-ip-address "$MASTER_ADDR" \
              --port="$MASTER_PORT" \
              --dashboard-host 0.0.0.0 \
              --dashboard-port="$DASHBOARD_PORT" \
              --num-gpus="$(nvidia-smi -L | wc -l)" \
              --temp-dir="$RAY_TEMP_DIR" \
              --disable-usage-stats

    # -------- 检查6379是否监听 --------
    echo "[MASTER] Verifying GCS service on port $MASTER_PORT..."
    sleep 5
    if ! nc -z "$MASTER_ADDR" "$MASTER_PORT"; then
        echo "[ERROR] GCS (port $MASTER_PORT) not reachable! Attempting restart..."
        ray stop --force
        sleep 3
        ray start --head \
                  --node-ip-address "$MASTER_ADDR" \
                  --port="$MASTER_PORT" \
                  --dashboard-host 0.0.0.0 \
                  --dashboard-port="$DASHBOARD_PORT" \
                  --num-gpus="$(nvidia-smi -L | wc -l)" \
                  --temp-dir="$RAY_TEMP_DIR" \
                  --disable-usage-stats
    fi

    # -------- 再次检查 --------
    if nc -z "$MASTER_ADDR" "$MASTER_PORT"; then
        echo "[MASTER] ✅ Ray Head started successfully!"
        echo "[MASTER] 🌐 Dashboard available at: http://$MASTER_ADDR:$DASHBOARD_PORT"
    else
        echo "[MASTER] ❌ Failed to start Ray Head on port $MASTER_PORT"
        exit 1
    fi

    python "${PWD}/ray_gpu_smoke.py" || {
        echo "[ERROR] Concurrent Ray GPU smoke test failed"
        exit 1
    }
fi

# ============================================
# ⏳ 等待 Master 节点可连通
# ============================================
echo "[INFO] Waiting for Master GCS ($MASTER_ADDR:$MASTER_PORT) to be ready..."
timeout "$RAY_START_TIMEOUT" bash -c "while ! nc -z $MASTER_ADDR $MASTER_PORT; do sleep 2; done"
if [ $? -ne 0 ]; then
    echo "[ERROR] Ray Head (GCS) not reachable after $RAY_START_TIMEOUT seconds!"
    ray stop --force
    exit 1
fi
echo "[INFO] All worker nodes are ready!"
ray status

# ============================================
# Start master
# ============================================
if [[ $IP_LIST == *"$MASTER_IP"* ]]; then
    ray list nodes
    SCRIPT_TO_RUN="${PWD}/train.sh"
    export SAVE_DIR="${PWD}/results/pdec"
    mkdir -p "$SAVE_DIR"
    cp "$SCRIPT_TO_RUN" "$SAVE_DIR"

    RUNTIME_ENV=$(jq -n --arg save_dir "$SAVE_DIR" '{
        "pip": ["ray==2.46.0", "click==8.2.1"],
        "working_dir": ".",
        "excludes": ["log/", "results/",  "train.parquet", "val.parquet", "verl", "pdec_decompiled"],
        "disable_caching": true,
        "env_vars": {
            "SAVE_DIR": $save_dir,
            "WANDB_DIR": $save_dir
        }
    }')

    echo "[MASTER] Submitting Ray Job to Dashboard at http://$MASTER_ADDR:$DASHBOARD_PORT ..."
    ray job submit --runtime-env-json="$RUNTIME_ENV" --address="http://$MASTER_ADDR:$DASHBOARD_PORT" -- bash "$SCRIPT_TO_RUN"
else
    echo "[WORKER] Monitoring connection to Master ($MASTER_ADDR:$MASTER_PORT)..."
    check_connection() {
        timeout 60 bash -c "while ! nc -z $MASTER_ADDR $MASTER_PORT; do sleep 5; done"
        return $?
    }
    while true; do
        if ! check_connection; then
            echo "[WORKER] Lost connection to Master. Exiting..."
            break
        fi
        sleep 60
    done
    ray stop --force
fi
