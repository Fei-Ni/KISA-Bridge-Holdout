#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "$0")/.." && pwd)
KISA_ROOT=${KISA_ROOT:-"$REPO_ROOT/third_party/KISA"}
PYTHON_BIN=${PYTHON_BIN:-python3}
UPSTREAM_COMMIT=a0d61ea9e6bf6524bb211cb9e5c5a84538083210
PATCH_PATH="$REPO_ROOT/patches/kisa_bridge_holdout.patch"

"$PYTHON_BIN" -c 'import torch, torchvision; print("PyTorch:", torch.__version__, "CUDA:", torch.cuda.is_available())' || {
  echo "Install a CUDA-compatible PyTorch and torchvision build before running this script." >&2
  exit 1
}

"$PYTHON_BIN" -m pip install -r "$REPO_ROOT/requirements.txt"
"$PYTHON_BIN" -m pip install 'git+https://github.com/openai/CLIP.git'

if [[ ! -d "$KISA_ROOT/.git" ]]; then
  mkdir -p "$(dirname "$KISA_ROOT")"
  git clone https://github.com/LongXinKou/KISA.git "$KISA_ROOT"
fi

if [[ -n "$(git -C "$KISA_ROOT" status --porcelain)" ]]; then
  if git -C "$KISA_ROOT" apply --reverse --check "$PATCH_PATH" >/dev/null 2>&1; then
    echo "KISA patch is already applied."
    exit 0
  fi
  echo "Refusing to modify a KISA checkout with unrelated local changes: $KISA_ROOT" >&2
  exit 1
fi

git -C "$KISA_ROOT" fetch origin "$UPSTREAM_COMMIT"
git -C "$KISA_ROOT" checkout --detach "$UPSTREAM_COMMIT"

if git -C "$KISA_ROOT" apply --reverse --check "$PATCH_PATH" >/dev/null 2>&1; then
  echo "KISA patch is already applied."
else
  git -C "$KISA_ROOT" apply --check "$PATCH_PATH"
  git -C "$KISA_ROOT" apply "$PATCH_PATH"
  echo "Applied the main-protocol KISA patch."
fi
