echo "CUDA_VISIBLE_DEVICES=$CUDA_VISIBLE_DEVICES"
nvidia-smi
pdec_path=/nfs_global/S/bijun/work/super/PDec

# Qwen3-0.6B, Qwen3-1.7B, Qwen3-4B
model_name=$1

deepspeed --master_port=11000 \
    $pdec_path/thirdparty/LLaMA-Factory/src/train.py \
    --deepspeed $pdec_path/thirdparty/LLaMA-Factory/examples/deepspeed/ds_z3_config.json \
    --stage sft \
    --do_train \
    --model_name_or_path $pdec_path/models/$model_name \
    --dataset pdec \
    --dataset_dir pdec_sft \
    --template qwen3_nothink \
    --finetuning_type full \
    --output_dir output_models/$model_name \
    --overwrite_cache \
    --overwrite_output_dir \
    --cutoff_len 4096 \
    --preprocessing_num_workers 1 \
    --per_device_train_batch_size 8 \
    --gradient_accumulation_steps 1 \
    --learning_rate 1e-5 \
    --lr_scheduler_type "cosine" \
    --max_grad_norm 1 \
    --logging_steps 10 \
    --save_steps 200 \
    --warmup_ratio 0.025 \
    --run_name "pdec-${model_name}" \
    --save_total_limit 3 \
    --gradient_checkpointing \
    --flash_attn "fa2" \
    --num_train_epochs 2 \
    --plot_loss \
    --bf16 1 \
    --val_size 1024 \
    --per_device_eval_batch_size 1 \
    --eval_strategy steps \
    --eval_steps 10