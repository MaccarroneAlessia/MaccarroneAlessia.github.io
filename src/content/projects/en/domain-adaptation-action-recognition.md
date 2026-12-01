---
title: "Multi-source Domain Adaptation for Action Recognition"
summary: "Adversarial multi-source domain adaptation that transfers HMDB-51 and UCF-101 to an unlabeled Kinetics-400 subset."
course: "Deep Learning Advanced Models and Methods (Track 9, team DataLost)"
tags: ["Deep Learning", "Domain Adaptation", "PyTorch", "Video", "I3D", "HPC / SLURM"]
repo: "https://github.com/MaccarroneAlessia/DomainAdaptation-Track9-DataLost"
report: "https://github.com/MaccarroneAlessia/DomainAdaptation-Track9-DataLost/blob/main/docs/REPORT.md"
presentation: "https://github.com/MaccarroneAlessia/DomainAdaptation-Track9-DataLost/blob/main/docs/Presentazione%20-%20DataLost%20UDA%20per%20il%20riconoscimento%20di%20azioni%20umane%20su%20video.pdf"
order: 0
---
Action recognition on an **unlabeled target domain** (a Kinetics-400 subset), learning from two labeled source datasets (HMDB-51 and UCF-101) over a closed set of 11 shared classes.

**Method**
- Features extracted once with a frozen **ImageNet-pretrained ResNet-50 inflated to 3D (I3D)** and cached, so training runs on lightweight embeddings instead of raw video.
- A shared encoder with one classifier per source and an adversarial **domain discriminator** trained through a **Gradient Reversal Layer** (custom `torch.autograd.Function`).
- A **confidence-weighted dynamic ensemble** that balances the two sources at inference time.
- Training and feature extraction designed for a SLURM/Apptainer cluster.

**Results** (target accuracy, ImageNet backbone)

| Model | Accuracy |
| :--- | :---: |
| Source-only baseline (no adaptation) | 0.667 |
| Multi-source DA, adversarial weight 1.0 | 0.713 |
| Multi-source DA + class rebalancing | **0.759** |

- **Data leakage found and fixed.** A first backbone pretrained on Kinetics-400 inflated the baseline to 0.756, because the target is a Kinetics subset, and hid the real domain shift. Switching to an ImageNet backbone gave an honest evaluation.
- **Multi-source helps:** HMDB-51 alone reaches 0.419 and UCF-101 alone 0.690, against 0.713 when combined.
- **Class imbalance:** undersampling the dominant `walk` class (548 to 150 clips) raised accuracy and made the two sources contribute equally (0.50 / 0.50).

**Team project** with Jhoannis Caccamo and Matteo Vullo. My part: training and evaluation, identifying the data leakage problem, and the interpretation of the metrics.
