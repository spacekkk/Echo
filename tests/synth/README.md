# Rule-based repairing
- First unzip ../main/results.tar.gz 
```bash
cd ../main
tar -zxvf results.tar.gz
cd -
```

- Then run dump_synth.py to dump the codes to repair. The edit distance is marked on the directory names. Versions are ranked based on the edit-distance. So verion_0 is the best prediction.
```bash
python dump_synth.py -b exebench -m pdec-1.3b
```
- Comparing the effects of editing.
```bash
# First see the initial differences.
python gen_diff.py --tid 101 --vid 1
# Study the predicted codes under repair and then edit the kth predicted code
# Then see the difference.
python gen_diff.py --tid 101 --vid 1
```
- Testing the mutator, rules are implemented in python/pdec/synth/synthesizer.py
```bash
# Set environment variable
export LIBCLANG_PATH=xxxxx
# 10-20 minutes
python test_synth.py -b exebench -k 10 
cd ../../benchmarks/exebench
python eval.py
```
