# Supplementary Pipeline

This folder contains code for the appendix-style supplementary experiments rather than the main benchmark/library-construction pipeline.

## Included Scripts

- `lemma-agent/batch4_formalize_topic_shards.py`
- `lemma-agent/batch4_pipeline_gpt51.py`
- `lemma-agent/batch4_prove_topic_groups.py`
- `lemma-agent/compilable_from_correct_complete_conditions.py`
- `lemma-agent/formalizer_repair_experiment.py`
- `lemma-agent/analyze_prompt_ablation.py`
- `lemma-agent/pass16_nontrivial_stats.py`

## Shell Helpers

- `run_batch4_grouped_prove_2ports.sh`
- `run_batch4_remaining_formalize_4ports.sh`
- `run_batch5_formalize_4shards.sh`
- `run_batch5_until_formalize.sh`
- `run_batch6_until_judge.sh`

## Notes

- These scripts were split out from the main `main_pipeline/` folder so that the main pipeline remains separate from supplementary work.
- The script filenames still reflect historical names such as `batch4` and `batch5`, even though the folders are renamed to match the paper’s terminology.
- A local copy of `lemma-agent/components/` is included here so these scripts keep their supporting helpers nearby.
