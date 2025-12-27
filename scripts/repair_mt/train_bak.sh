set -x
export WANDB_MODE=offline
unset ROCR_VISIBLE_DEVICES
export ROCR_VISIBLE_DEVICES=""

pdec_path=/nfs_global/S/bijun/work/super/PDec
model_path=${pdec_path}/scripts/sft/output_models/ds-coder-1.3b-instruct/checkpoint-19800
cur_path=${pdec_path}/scripts/repair_mt
cp pdec_interaction.py ${pdec_path}/thirdparty/verl/verl/interactions/
export VERL_LOGGING_LEVEL=DEBUG


python -m verl.trainer.main_ppo \
    algorithm.adv_estimator=grpo \
    data.train_files=${cur_path}/train.parquet \
    data.val_files=${cur_path}/val.parquet \
    data.train_batch_size=256 \
    data.max_prompt_length=4096 \
    data.max_response_length=2048 \
    data.filter_overlong_prompts=True \
    data.truncation='error' \
    data.return_raw_chat=True \
    actor_rollout_ref.model.path=${model_path} \
    actor_rollout_ref.actor.optim.lr=1e-6 \
    actor_rollout_ref.model.use_remove_padding=True \
    actor_rollout_ref.actor.ppo_mini_batch_size=256 \
    actor_rollout_ref.actor.ppo_micro_batch_size_per_gpu=16 \
    actor_rollout_ref.actor.use_kl_loss=True \
    actor_rollout_ref.actor.kl_loss_coef=0.001 \
    actor_rollout_ref.actor.kl_loss_type=low_var_kl \
    actor_rollout_ref.actor.entropy_coeff=0 \
    actor_rollout_ref.model.enable_gradient_checkpointing=True \
    actor_rollout_ref.model.use_fused_kernels=True \
    actor_rollout_ref.actor.fsdp_config.param_offload=False \
    actor_rollout_ref.actor.fsdp_config.optimizer_offload=False \
    actor_rollout_ref.hybrid_engine=True\
    actor_rollout_ref.rollout.n=5 \
    actor_rollout_ref.rollout.name=sglang \
    actor_rollout_ref.rollout.gpu_memory_utilization=0.85 \
    actor_rollout_ref.rollout.tensor_model_parallel_size=1 \
    actor_rollout_ref.rollout.log_prob_micro_batch_size_per_gpu=16 \
    actor_rollout_ref.rollout.enable_chunked_prefill=False\
    actor_rollout_ref.rollout.multi_turn.enable=True\
    actor_rollout_ref.rollout.multi_turn.tokenization_sanity_check_mode=disable \
    actor_rollout_ref.rollout.multi_turn.interaction_config_path=$cur_path/pdec_interaction_config.yaml \
    actor_rollout_ref.rollout.multi_turn.max_user_turns=2\
    actor_rollout_ref.rollout.enforce_eager=True \
    actor_rollout_ref.rollout.free_cache_engine=True \
    actor_rollout_ref.rollout.multi_turn.max_assistant_turns=2 \
    actor_rollout_ref.rollout.multi_turn.format=hermes \
    actor_rollout_ref.ref.log_prob_micro_batch_size_per_gpu=16 \
    actor_rollout_ref.ref.fsdp_config.param_offload=True \
    algorithm.use_kl_in_reward=False \
    custom_reward_function.path=reward.py\
    custom_reward_function.name=compute_score_wrapper\
    trainer.critic_warmup=0 \
    trainer.logger=['wandb'] \
    trainer.project_name='PDec' \
    trainer.experiment_name='multi-turn' \
    trainer.default_local_dir=$SAVE_DIR \
    trainer.n_gpus_per_node=8 \
    trainer.nnodes=1 \
    trainer.save_freq=100 \
    trainer.test_freq=5 \
    trainer.total_epochs=20 $@
