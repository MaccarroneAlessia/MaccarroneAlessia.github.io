---
title: "Multi-source Domain Adaptation for action recognition"
summary: "Action recognition in video: the model learns from HMDB-51 and UCF-101, which are labeled, and adapts to an unlabeled Kinetics-400 subset, using adversarial Domain Adaptation."
course: "Deep Learning Advanced Models and Methods (Track 9, team DataLost)"
tags: ["Deep Learning", "Domain Adaptation", "PyTorch", "Video", "I3D", "HPC / SLURM"]
repo: "https://github.com/MaccarroneAlessia/DomainAdaptation-Track9-DataLost"
report: "https://github.com/MaccarroneAlessia/DomainAdaptation-Track9-DataLost/blob/main/docs/REPORT.md"
presentation: "https://github.com/MaccarroneAlessia/DomainAdaptation-Track9-DataLost/blob/main/docs/Presentazione%20-%20DataLost%20UDA%20per%20il%20riconoscimento%20di%20azioni%20umane%20su%20video.pdf"
order: 0
---
Action recognition in video without labels. The model works on an unlabeled subset of Kinetics-400, and it learns from two labeled datasets, HMDB-51 and UCF-101, over 11 classes they share.

How the method works:
- Features are extracted once with a frozen I3D network (ResNet-50 inflated to 3D), pretrained on ImageNet, and saved to disk. Training then runs on compact feature vectors instead of raw video.
- A shared encoder, one classifier per source, and a domain discriminator, which tries to tell which dataset a video comes from. The discriminator is trained with a Gradient Reversal Layer. It flips the gradient, so the encoder learns features that do not reveal the source dataset (implemented as a custom `torch.autograd.Function`).
- At inference, a dynamic ensemble weighted by confidence combines the two sources.
- Training and feature extraction were designed for a SLURM and Apptainer cluster.

Results (target accuracy, ImageNet backbone):

| Model | Accuracy |
| :--- | :---: |
| Source-only baseline, no Domain Adaptation | 0.667 |
| Multi-source Domain Adaptation, adversarial weight 1.0 | 0.713 |
| Multi-source Domain Adaptation + class rebalancing | 0.759 |

- A first backbone pretrained on Kinetics-400 raised the baseline to 0.756. The target is a Kinetics subset, so that number was inflated by pretraining. With an ImageNet backbone the evaluation became valid. The problem was found and fixed.
- With both sources, accuracy is 0.713, against 0.419 for HMDB-51 alone and 0.690 for UCF-101 alone. Compared with UCF-101 alone, the gain is about two points.
- Undersampling the most frequent class, `walk`, from 548 to 150 clips improved accuracy and gave both sources the same weight (0.50 / 0.50).

Team project with Jhoannis Caccamo and Matteo Vullo. My part: training and evaluation, finding the data leakage problem, and reading the metrics.
