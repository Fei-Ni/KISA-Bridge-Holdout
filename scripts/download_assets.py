#!/usr/bin/env python3
from pathlib import Path

from huggingface_hub import snapshot_download


repo_root = Path(__file__).resolve().parents[1]
model_dir = repo_root / "artifacts" / "model"
data_dir = repo_root / "artifacts" / "data"

snapshot_download(
    repo_id="spikefly/kisa-bridge-holdout",
    allow_patterns=["model_holdout.pth.tar"],
    local_dir=model_dir,
)
snapshot_download(
    repo_id="spikefly/kisa-bridge-holdout-data",
    repo_type="dataset",
    allow_patterns=["holdout_train.h5", "holdout_test.h5", "skill.json"],
    local_dir=data_dir,
)

print(f"Checkpoint downloaded to {model_dir}")
print(f"Dataset downloaded to {data_dir}")
