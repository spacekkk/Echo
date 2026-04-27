python decompile_llm.py -n DeepSeek-R1-0528 -b human_eval
cd ../../benchmarks/human_eval
python eval.py
cd -
python decompile_llm.py -n DeepSeek-R1-0528 -b exebench
cd ../../benchmarks/exebench
python eval.py
cd - 
python decompile_llm.py -n DeepSeek-R1-0528 -b synthesis
cd ../../benchmarks/synthesis
python eval.py
cd -