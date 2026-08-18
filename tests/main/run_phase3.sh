python ../../scripts/decompile/decompile_pdec.py -b human_eval --phase-3-from records/human_eval_pdec-1.3b_pipeline_10_10_0.phase_2.json --phase-3-rounds 5 
python ../../scripts/decompile/decompile_pdec.py -b synthesis --phase-3-from records/synthesis_pdec-1.3b_pipeline_10_10_0.phase_2.json --phase-3-rounds 5 
python ../../scripts/decompile/decompile_pdec.py -b exebench --phase-3-from records/exebench_pdec-1.3b_pipeline_10_10_0.phase_2.json --phase-3-rounds 5 
