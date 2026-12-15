#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
if [[ -x "$HOME/venvs/dsan/bin/python" && -z "${VIRTUAL_ENV:-}" ]]; then
  source "$HOME/venvs/dsan/bin/activate"
fi
export QUARTO_PYTHON="$(command -v python)"
export LOKY_MAX_CPU_COUNT=2 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
if [[ "${1:-}" == "--execute" ]]; then
  for part in data-collection data-cleaning eda unsupervised-learning supervised-learning; do
    python -m jupyter nbconvert --execute --to notebook --inplace \
      --ExecutePreprocessor.timeout=240 --ExecutePreprocessor.kernel_name=python3 \
      "technical-details/$part/main.ipynb"
  done
fi
quarto render
