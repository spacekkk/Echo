N_GPUS=$1
vllm serve  pdec_1.3b_repair --port 8000\
            --max-model-len 8192\
            --gpu-memory-utilization 0.82\
            --tensor-parallel-size ${N_GPUS}


