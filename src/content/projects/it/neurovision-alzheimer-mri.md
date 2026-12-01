---
title: "NeuroVision: Alzheimer e demenza da risonanza magnetica"
summary: "Classificazione di immagini MRI cerebrali con deep learning, binaria e a quattro classi, con un'app Streamlit."
course: "Deep Learning: Core Models and Methods"
tags: ["Deep Learning", "PyTorch", "Imaging medico", "Transfer Learning", "ResNet", "Vision Transformer", "Streamlit"]
repo: "https://github.com/Massyiwnl/neurovisiondl-unict-dlcmm-Maccarrone-Brancaforte-Cassia"
report: "https://github.com/Massyiwnl/neurovisiondl-unict-dlcmm-Maccarrone-Brancaforte-Cassia/blob/main/RelazioneDeepLearningCMM%20-%20NeuroVisionDL.pdf"
order: 0.5
---
**Progetto di gruppo** con Massimiliano Cassia e Martina Brancaforte: classificare, a partire da immagini di risonanza magnetica (MRI) cerebrale, il grado di demenza associato alla malattia di Alzheimer, usando l'**Augmented Alzheimer MRI Dataset** di Kaggle.

**Due fasi**

| Fase | Compito | Modelli confrontati |
| :--- | :--- | :--- |
| 1 | Binaria: sano o affetto | MLP di riferimento, ResNet-18 |
| 2 | Quattro classi: nessuna demenza, molto lieve, lieve, moderata | MLP, MobileNetV2, ResNet-18, ViT-B/16 |

- Transfer learning sulle architetture di visione, in PyTorch.
- Valutazione con precision, recall, F1 e matrici di confusione.
- App **Streamlit** per caricare un'immagine e vedere le probabilità delle classi, da eseguire in locale con i pesi addestrati.

**Limite della valutazione.** Il codice divide a caso in addestramento, validazione e test le immagini **già aumentate**: varianti della stessa immagine originale finiscono con ogni probabilità in insiemi diversi (*data leakage*). Per questo non riporto qui le accuratezze: la valutazione va rifatta separando le immagini originali prima dell'aumento, idealmente per paziente.

Progetto accademico: non è uno strumento diagnostico.
