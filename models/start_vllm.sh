export UVICORN_ACCESS_LOG=false
export LOGLEVEL=WARNING
N_GPUS=$1
#model=pdec
model=llm4dec-6.7b-v2
vllm serve  $model --port 8000\
            --max-model-len 8192\
            --gpu-memory-utilization 0.82\
            --tensor-parallel-size ${N_GPUS}\



