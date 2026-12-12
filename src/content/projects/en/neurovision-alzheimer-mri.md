---
title: "NeuroVision: Alzheimer's and dementia from MRI"
summary: "Deep learning models that classify brain MRI scans: first healthy vs affected, then four levels of dementia. Includes a Streamlit web app."
course: "Deep Learning: Core Models and Methods"
tags: ["Deep Learning", "PyTorch", "Medical Imaging", "Transfer Learning", "ResNet", "Vision Transformer", "Streamlit"]
repo: "https://github.com/Massyiwnl/neurovisiondl-unict-dlcmm-Maccarrone-Brancaforte-Cassia"
report: "https://github.com/Massyiwnl/neurovisiondl-unict-dlcmm-Maccarrone-Brancaforte-Cassia/blob/main/RelazioneDeepLearningCMM%20-%20NeuroVisionDL.pdf"
order: 0.5
---
Team project with Massimiliano Cassia and Martina Brancaforte. The work classifies the level of dementia linked to Alzheimer's from brain MRI scans, using the Augmented Alzheimer MRI Dataset on Kaggle.

| Stage | Task | Models compared |
| :--- | :--- | :--- |
| 1 | Two classes: healthy or affected | MLP baseline, ResNet-18 |
| 2 | Four classes: no dementia, very mild, mild, moderate | MLP, MobileNetV2, ResNet-18, ViT-B/16 (Vision Transformer) |

- Transfer learning, meaning reuse of networks already trained on general images, applied to vision architectures, in PyTorch.
- Evaluation with precision, recall, F1 and confusion matrices.
- Streamlit app: upload an MRI scan and see the probability for each class. It runs locally with the trained weights.

Evaluation issue. The code randomly splits the already augmented images into training, validation and test sets. Variants of the same original image can end up in different sets (data leakage). For this reason I do not report accuracy. The evaluation should be redone by splitting the original images before augmentation, ideally by patient.

Academic project, not a diagnostic tool.
