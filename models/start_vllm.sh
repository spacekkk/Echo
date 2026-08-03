export UVICORN_ACCESS_LOG=false
export LOGLEVEL=WARNING
N_GPUS=$1
model=pdec-1.3b
vllm serve  $model --port 8000\
            --max-model-len 8192\
            --gpu-memory-utilization 0.8\
            --tensor-parallel-size ${N_GPUS}\



