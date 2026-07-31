#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "$0")" && pwd)

bash "$REPO_ROOT/scripts/setup_kisa.sh"
bash "$REPO_ROOT/scripts/download_assets.sh"
bash "$REPO_ROOT/verify.sh"
