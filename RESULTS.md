# End-to-end verification record

Date: 2026-07-31

The public repository was cloned into a clean temporary directory, upstream KISA was checked out at
`a0d61ea9e6bf6524bb211cb9e5c5a84538083210`, and
`patches/kisa_bridge_holdout.patch` was applied. All four uploaded artifacts passed the SHA-256
manifest before evaluation.

Evaluation environment:

- Python 3.10
- PyTorch 2.13.0+cu130
- NVIDIA RTX 5090
- Evaluation seeds 42, 32, and 2

Command:

```bash
bash verify.sh
```

Key output:

```text
parameters_count_grad: 14714880
parameters_count_all: 164335617

Number Error: 0.022222222222222223
F1_score: 98.60000000000001
MAE: 0.8177778116861979
Average Alarm False: 0.14814814814814814

IoU: 19.231746332512962
Top-1 Accuracy: 94.33333367109299
Top-1 Accuracy std: 0.47140449269313367
Top-3 Accuracy: 100.0
Top-3 Accuracy std: 0.0
```
