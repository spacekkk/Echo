export WANDB_MODE=offline
export TRITON_CACHE_DIR=/nfs_global/S/bijun/triton_cache

deepspeed --master_port=11000 \
    ../../../thirdparty/LLaMA-Factory/src/train.py \
    --deepspeed ../../../thirdparty/LLaMA-Factory/examples/deepspeed/ds_z3_config.json \
    --stage sft \
    --do_train \
    --model_name_or_path /nfs_global/S/bijun/models/llm4dec_1.3b \
    --dataset pdec \
    --dataset_dir ../data/pdec_sft \
    --template empty \
    --finetuning_type full \
    --output_dir output_models/pdec_1.3b-sft \
    --overwrite_cache \
    --overwrite_output_dir \
    --cutoff_len 4096 \
    --val_size=0.01 \
    --preprocessing_num_workers 256 \
    --per_device_train_batch_size 16 \
    --gradient_accumulation_steps 16 \
    --learning_rate 5e-6 \
    --lr_scheduler_type "cosine" \
    --max_grad_norm 1.0 \
    --logging_steps 10 \
    --save_steps 100 \
    --warmup_ratio 0.025 \
    --run_name "pdec-sft" \
    --save_total_limit 10 \
    --gradient_checkpointing \
    --flash_attn "fa2" \
    --num_train_epochs 1.0 \
    --plot_loss \
    --bf16 1 