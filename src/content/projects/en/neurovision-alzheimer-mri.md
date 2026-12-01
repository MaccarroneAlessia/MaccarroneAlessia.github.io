---
title: "NeuroVision: Alzheimer's and dementia from MRI"
summary: "Deep learning classification of brain MRI images, binary and four-class, with a Streamlit app."
course: "Deep Learning: Core Models and Methods"
tags: ["Deep Learning", "PyTorch", "Medical Imaging", "Transfer Learning", "ResNet", "Vision Transformer", "Streamlit"]
repo: "https://github.com/Massyiwnl/neurovisiondl-unict-dlcmm-Maccarrone-Brancaforte-Cassia"
report: "https://github.com/Massyiwnl/neurovisiondl-unict-dlcmm-Maccarrone-Brancaforte-Cassia/blob/main/RelazioneDeepLearningCMM%20-%20NeuroVisionDL.pdf"
order: 0.5
---
**Team project** with Massimiliano Cassia and Martina Brancaforte: classifying the level of dementia associated with Alzheimer's disease from brain magnetic resonance (MRI) images, using the **Augmented Alzheimer MRI Dataset** from Kaggle.

**Two stages**

| Stage | Task | Models compared |
| :--- | :--- | :--- |
| 1 | Binary: healthy or affected | MLP baseline, ResNet-18 |
| 2 | Four classes: non, very mild, mild, moderate dementia | MLP, MobileNetV2, ResNet-18, ViT-B/16 |

- Transfer learning on vision architectures, in PyTorch.
- Evaluation with precision, recall, F1 and confusion matrices.
- A **Streamlit** app to upload an image and see the class probabilities, run locally with the trained weights.

**Limit of the evaluation.** The code randomly splits the **already augmented** images into training, validation and test sets: variants of the same original image very likely end up in different sets (*data leakage*). For this reason I do not report accuracies here: the evaluation needs to be redone by splitting the original images before augmentation, ideally by patient.

Academic project: it is not a diagnostic tool.
