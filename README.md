# KISA Bridge Holdout Evaluation

Reproducibility package for the main evaluation protocol of project metric 1.1:
scene-instruction understanding on a BridgeData V2-derived holdout split.

## Reported result

| Metric | Result | Protocol |
|---|---:|---|
| Top-1 Accuracy | **94.3%** | 12 held-out source trajectories, never used for training |
| Top-3 Accuracy | **100.0%** | Same holdout protocol |

The public GitHub patch and the uploaded artifact hashes were re-tested end-to-end on 2026-07-31.
The exact output is recorded in [`RESULTS.md`](RESULTS.md).

The published H5 files contain 500 training episodes and 60 holdout episodes. Each episode has
48 RGB frames at 224×224. They were constructed from 80 training and 12 held-out BridgeData V2
source trajectories spanning 12 skills.

## Public artifacts

- Checkpoint: <https://huggingface.co/spikefly/kisa-bridge-holdout>
- Dataset: <https://huggingface.co/datasets/spikefly/kisa-bridge-holdout-data>
- Upstream KISA: <https://github.com/LongXinKou/KISA>

The checkpoint is the ViT-B/16 main-protocol model. It is not interchangeable with the separate
RN50 checkpoint used for the 100% same-distribution supporting result.

## Quick start

Use Linux, Python 3.10, an NVIDIA GPU, and a CUDA-compatible PyTorch installation. Install PyTorch
and torchvision for the machine first, then run:

```bash
git clone https://github.com/Fei-Ni/KISA-Bridge-Holdout.git
cd KISA-Bridge-Holdout
bash run.sh
```

`run.sh` performs three steps:

1. clones upstream KISA at the tested commit and applies the three required changes;
2. downloads the public checkpoint and H5 data from Hugging Face and verifies SHA-256 hashes;
3. runs upstream `test.py` with the main-protocol paths and settings.

The expected final output includes:

```text
Top-1 Accuracy: approximately 94.3
Top-3 Accuracy: 100.0
```

To run each stage separately:

```bash
bash scripts/setup_kisa.sh
bash scripts/download_assets.sh
bash verify.sh
```

Optional environment variables:

```bash
PYTHON_BIN=/path/to/python KISA_DEVICE=cuda bash run.sh
```

## What is patched

The patch in `patches/kisa_bridge_holdout.patch` is applied to upstream commit
`a0d61ea9e6bf6524bb211cb9e5c5a84538083210` and makes only the changes needed by this checkpoint:

1. select the CLIP ViT-B/16 visual backbone used during training;
2. set the contrastive-loss temperature to 0.1;
3. fix `Calculate_Skill_TOPK` when labels have shape `(batch, time, 1)`.

The third change fixes an upstream broadcasting error. Without squeezing the last label dimension,
`(b,t,1)` labels are compared as a cross-frame matrix instead of frame-by-frame, which depresses
the reported Top-K score.

Imports for unused LIV/R3M/VIP backbones are also made optional so the vclip-only evaluation does
not require those packages.

## Artifact layout

After downloading:

```text
artifacts/
  model/model_holdout.pth.tar
  data/holdout_train.h5
  data/holdout_test.h5
  data/skill.json
third_party/
  KISA/
```

Exact hashes are recorded in `SHA256SUMS` and checked before evaluation.

## Provenance

- KISA upstream commit: `a0d61ea9e6bf6524bb211cb9e5c5a84538083210`
- Model: frozen OpenAI CLIP ViT-B/16 plus a two-layer temporal Transformer
- Checkpoint configuration: hidden size 1024, 8 attention heads, 2 Transformer layers
- Evaluation seeds: 42, 32, and 2, following upstream `test.py`
- Reported run environment: Python 3.10, PyTorch 2.13.0+cu130, RTX 5090

KISA is an upstream research repository. Its own licensing terms apply to the cloned source. This
repository contains only the evaluation wrapper, patch, checksums, and documentation.
