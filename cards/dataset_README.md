---
pretty_name: KISA Bridge Holdout Evaluation Data
task_categories:
- video-classification
tags:
- robotics
- bridge-data-v2
- keyframe-detection
- skill-annotation
size_categories:
- 1K<n<10K
---

# KISA Bridge Holdout Evaluation Data

BridgeData V2-derived H5 files for the main evaluation protocol of project metric 1.1.

## Files

| File | Contents | SHA-256 |
|---|---|---|
| `holdout_train.h5` | 500 training episodes | `da1ffbd3a9f3d270113d61bd34dba489300c253a5d309083dc37da2e11c737fc` |
| `holdout_test.h5` | 60 holdout episodes | `e52cb0202a36d07db192a1802373c06fa024d2e36a24059515b8380991ff0db7` |
| `skill.json` | 12-skill text library | `460ebf9c10c82cce74795ac19e8cebb4b44f5738d1819266d6f1bb97c3a2e90c` |

Each episode contains 48 RGB frames at 224×224 plus captions, framewise skill labels, keyframe
indices, and ground-truth scores. The split was constructed from 80 training and 12 held-out
source trajectories; held-out trajectories never appear in training.

Checkpoint and model card: <https://huggingface.co/spikefly/kisa-bridge-holdout>

Code and one-command evaluation: <https://github.com/Fei-Ni/KISA-Bridge-Holdout>

The files are derived from BridgeData V2. Users are responsible for following the original
dataset's terms and citation requirements.
