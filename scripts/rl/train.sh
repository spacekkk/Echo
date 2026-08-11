#!/usr/bin/env bash
set -euo pipefail
set -x

export WANDB_MODE=${WANDB_MODE:-offline}
unset ROCR_VISIBLE_DEVICES

pdec_path=/nfs_global/S/bijun/work/super/PDec
cur_path=${pdec_path}/scripts/rl_2
model_path=${MODEL_PATH:-${pdec_path}/models/Qwen3-4B}
save_dir=${SAVE_DIR:-${cur_path}/checkpoints/qwen3-4b-smoke}
num_gpus=${NUM_GPUS:-8}
bs=8

python -m verl.trainer.main_ppo \
    algorithm.adv_estimator=grpo \
    data.train_files="${cur_path}/train.parquet" \
    data.val_files="${cur_path}/val.parquet" \
    data.train_batch_size=128 \
    data.val_batch_size=256 \
    data.max_prompt_length=2048 \
    data.max_response_length=2048 \
    data.filter_overlong_prompts=True \
    data.filter_overlong_prompts_workers=16 \
    data.truncation=error \
    actor_rollout_ref.model.path="${model_path}" \
    actor_rollout_ref.actor.optim.lr=1e-6 \
    actor_rollout_ref.actor.ppo_mini_batch_size=128 \
    actor_rollout_ref.actor.ppo_micro_batch_size_per_gpu=${bs} \
    actor_rollout_ref.actor.use_kl_loss=False \
    actor_rollout_ref.actor.entropy_coeff=0 \
    actor_rollout_ref.model.enable_gradient_checkpointing=True \
    actor_rollout_ref.actor.fsdp_config.param_offload=False \
    actor_rollout_ref.actor.fsdp_config.optimizer_offload=False \
    actor_rollout_ref.rollout.enable_chunked_prefill=True \
    actor_rollout_ref.rollout.log_prob_micro_batch_size_per_gpu=${bs} \
    actor_rollout_ref.rollout.tensor_model_parallel_size=1 \
    actor_rollout_ref.rollout.name=vllm \
    actor_rollout_ref.rollout.max_model_len=4096 \
    actor_rollout_ref.rollout.gpu_memory_utilization=0.5 \
    actor_rollout_ref.rollout.n=5 \
    actor_rollout_ref.ref.log_prob_micro_batch_size_per_gpu=${bs} \
    actor_rollout_ref.ref.fsdp_config.param_offload=True \
    algorithm.use_kl_in_reward=False \
    reward_model.reward_manager=naive \
    custom_reward_function.path="${cur_path}/reward.py" \
    custom_reward_function.name=compute_score_wrapper \
    trainer.critic_warmup=0 \
    trainer.use_legacy_worker_impl=auto \
    trainer.logger='[console,wandb]' \
    trainer.project_name=PDec \
    trainer.experiment_name=qwen3-4b-smoke \
    trainer.default_local_dir="${save_dir}" \
    trainer.n_gpus_per_node="${num_gpus}" \
    trainer.nnodes=1 \
    trainer.log_val_generations=3 \
    trainer.val_before_train=False \
    trainer.save_freq=100 \
    trainer.test_freq=2 \
    trainer.total_epochs=1 \
    "$@"
