export NEED_HEADER=TRUE
python3 decompile_llm4dec.py -n llm4dec-6.7b-v1.5  -b human_eval
cd ../../benchmarks/human_eval
python eval.py
cd -
python3 decompile_llm4dec.py -n llm4dec-6.7b-v1.5  -b exebench_real
cd ../../benchmarks/exebench_real
python eval.py
cd -
python3 decompile_llm4dec.py -n llm4dec-6.7b-v1.5  -b synthesis
cd ../../benchmarks/synthesis
python eval.py
cd -
#python3 decompile_llm4dec.py -n llm4dec-6.7b-v2  -b human_eval
#cd ../../benchmarks/human_eval
#python eval.py
#cd -
#python3 decompile_llm4dec.py -n llm4dec-6.7b-v2  -b exebench_real
#cd ../../benchmarks/exebench_real
#python eval.py
#cd -
#python3 decompile_llm4dec.py -n llm4dec-6.7b-v2  -b synthesis
#cd ../../benchmarks/synthesis
#python eval.py
#cd -
unset NEED_HEADER
