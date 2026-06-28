#python decompile_llm.py -n DeepSeek-R1-0528 -b human_eval
#cd ../../benchmarks/human_eval
#python eval.py
#cd -
python decompile_llm.py -n DeepSeek-R1-0528 -b exebench_real
cd ../../benchmarks/exebench_real
python eval.py
cd - 
#python decompile_llm.py -n DeepSeek-R1-0528 -b synthesis
#cd ../../benchmarks/synthesis
#python eval.py
#cd -