#python3 decompile_pdec.py -b human_eval --unknown-configs
#cd ../../benchmarks/human_eval
#python eval.py
#cd -
#python3 decompile_pdec.py -b synthesis --unknown-configs
#cd ../../benchmarks/synthesis
#python eval.py
#cd -
python3 decompile_pdec.py -b exebench_real --unknown-configs
cd ../../benchmarks/exebench_real
python eval.py
cd -


#python3 decompile_pdec.py -b human_eval --phase-1-rounds 100 --phase-2-rounds 0
#python3 decompile_pdec.py -b human_eval --phase-1-rounds 10 --phase-2-rounds 90
