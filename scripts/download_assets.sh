#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "$0")/.." && pwd)
PYTHON_BIN=${PYTHON_BIN:-python3}

"$PYTHON_BIN" -m pip install 'huggingface_hub>=0.25'
"$PYTHON_BIN" "$REPO_ROOT/scripts/download_assets.py"
"$PYTHON_BIN" "$REPO_ROOT/scripts/verify_assets.py"
