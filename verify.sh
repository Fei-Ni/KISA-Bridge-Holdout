#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "$0")" && pwd)
KISA_ROOT=${KISA_ROOT:-"$REPO_ROOT/third_party/KISA"}
PYTHON_BIN=${PYTHON_BIN:-python3}
KISA_DEVICE=${KISA_DEVICE:-cuda}
MODEL_PATH="$REPO_ROOT/artifacts/model/model_holdout.pth.tar"
TRAIN_PATH="$REPO_ROOT/artifacts/data/holdout_train.h5"
TEST_PATH="$REPO_ROOT/artifacts/data/holdout_test.h5"

if [[ ! -f "$KISA_ROOT/test.py" ]]; then
  echo "KISA is not prepared. Run: bash scripts/setup_kisa.sh" >&2
  exit 1
fi

for required_file in "$MODEL_PATH" "$TRAIN_PATH" "$TEST_PATH" "$REPO_ROOT/artifacts/data/skill.json"; do
  if [[ ! -f "$required_file" ]]; then
    echo "Missing artifact: $required_file" >&2
    echo "Run: bash scripts/download_assets.sh" >&2
    exit 1
  fi
done

"$PYTHON_BIN" "$REPO_ROOT/scripts/verify_assets.py"

if [[ "$KISA_DEVICE" == cuda* ]]; then
  "$PYTHON_BIN" -c 'import torch; assert torch.cuda.is_available(), "CUDA is required but unavailable"'
fi

cd "$KISA_ROOT"
"$PYTHON_BIN" test.py \
  --device "$KISA_DEVICE" \
  --visual_representation vclip \
  --model_path "$MODEL_PATH" \
  --train_path "$TRAIN_PATH" \
  --test_path "$TEST_PATH"
