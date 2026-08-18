python ../../scripts/decompile/decompile_pdec.py -b synthesis --phase-3-from records/synthesis_pdec-1.3b_pipeline_10_10_0.phase_1.json --phase-3-rounds 0 --phase-2-rounds 0 --phase-1-rounds 0
cd ../../benchmarks/synthesis
python eval.py
cd -
python ../../scripts/decompile/decompile_pdec.py -b synthesis --phase-3-from records/synthesis_pdec-1.3b_pipeline_10_10_0.phase_2.json --phase-3-rounds 0 --phase-2-rounds 0 --phase-1-rounds 0
cd ../../benchmarks/synthesis
python eval.py
cd -
python ../../scripts/decompile/decompile_pdec.py -b synthesis --phase-3-from records/synthesis_pdec-1.3b_pipeline_10_10_5.phase_3.json --phase-3-rounds 0 --phase-2-rounds 0 --phase-1-rounds 0
cd ../../benchmarks/synthesis
python eval.py
cd -
