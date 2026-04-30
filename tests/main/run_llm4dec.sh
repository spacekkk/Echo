python3 decompile_llm4dec.py -b human_eval
cd ../../benchmarks/human_eval
python eval.py
cd -
python3 decompile_llm4dec.py -b synthesis
cd ../../benchmarks/synthesis
python eval.py
cd -
python3 decompile_llm4dec.py -b exebench
cd ../../benchmarks/exebench
python eval.py
cd -
