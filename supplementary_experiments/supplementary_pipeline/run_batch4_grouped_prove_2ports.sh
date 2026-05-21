#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
REPO_ROOT=$(cd "${SCRIPT_DIR}/../../.." && pwd)
PYTHON_BIN="${REPO_ROOT}/.venv/bin/python"

if [[ -z "${OPENAI_API_KEY:-}" ]]; then
  echo "OPENAI_API_KEY is not set" >&2
  exit 1
fi

"${PYTHON_BIN}" "${SCRIPT_DIR}/lemma-agent/batch4_prove_topic_groups.py" \
  --topics "Algebra/Polynomial/Taylor,LinearAlgebra/Matrix/SemiringInverse" \
  --kimina-url http://localhost:8007 \
  > batch4_prove_group_taylor_semiringinverse.log 2>&1 &

"${PYTHON_BIN}" "${SCRIPT_DIR}/lemma-agent/batch4_prove_topic_groups.py" \
  --topics "LinearAlgebra/Finsupp/Pi,NumberTheory/NumberField/Norm,RingTheory/Polynomial/HilbertPoly" \
  --kimina-url http://localhost:8008 \
  > batch4_prove_group_rest.log 2>&1 &

echo "Launched grouped Batch4 prove jobs on ports 8007 and 8008."
