#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
REPO_ROOT=$(cd "${SCRIPT_DIR}/../../.." && pwd)
PYTHON_BIN="${REPO_ROOT}/.venv/bin/python"

if [[ -z "${OPENAI_API_KEY:-}" ]]; then
  echo "OPENAI_API_KEY is not set" >&2
  exit 1
fi

topics=(
  "LinearAlgebra/Finsupp/Pi"
  "LinearAlgebra/Matrix/SemiringInverse"
  "NumberTheory/NumberField/Norm"
  "RingTheory/Polynomial/HilbertPoly"
)

ports=(8003 8004 8005 8006)

for idx in "${!topics[@]}"; do
  topic="${topics[$idx]}"
  port="${ports[$idx]}"
  slug="${topic//\//__}"
  for shard in 0 1 2 3; do
    "${PYTHON_BIN}" "${SCRIPT_DIR}/lemma-agent/batch4_formalize_topic_shards.py" \
      --topic "$topic" \
      --kimina-url "http://localhost:${port}" \
      --workers 1 \
      --num-shards 4 \
      --shard-index "$shard" \
      > "batch4_formalize_${slug}_shard_${shard}.log" 2>&1 &
  done
done

echo "Launched Batch4 remaining-topic formalize jobs across ports 8003/8004/8005/8006."
