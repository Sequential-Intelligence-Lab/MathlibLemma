#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
REPO_ROOT=$(cd "${SCRIPT_DIR}/../../.." && pwd)
PYTHON_BIN="${REPO_ROOT}/.venv/bin/python"

: "${OPENAI_API_KEY:?OPENAI_API_KEY must be set}"

"${PYTHON_BIN}" "${SCRIPT_DIR}/lemma-agent/batch4_pipeline_gpt51.py" \
  --batch-root "${REPO_ROOT}/mathlib4-lemma/Batch5" \
  --selected-topics-file "${REPO_ROOT}/mathlib4-lemma/Batch5/_selected_topics.json" \
  --stages prepare,generate,split,judge,formalize \
  --kimina-url http://localhost:8010 \
  --workers 1
