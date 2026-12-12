---
title: "NeuroVision: Alzheimer e demenza da risonanza magnetica"
summary: "Classificazione di risonanze magnetiche cerebrali con deep learning: prima sano o malato, poi quattro livelli di demenza. Include un'app web Streamlit per provare i modelli."
course: "Deep Learning: Core Models and Methods"
tags: ["Deep Learning", "PyTorch", "Medical Imaging", "Transfer Learning", "ResNet", "Vision Transformer", "Streamlit"]
repo: "https://github.com/Massyiwnl/neurovisiondl-unict-dlcmm-Maccarrone-Brancaforte-Cassia"
report: "https://github.com/Massyiwnl/neurovisiondl-unict-dlcmm-Maccarrone-Brancaforte-Cassia/blob/main/RelazioneDeepLearningCMM%20-%20NeuroVisionDL.pdf"
order: 0.5
---
Progetto di gruppo con Massimiliano Cassia e Martina Brancaforte: classificare il grado di demenza legato all'Alzheimer a partire da risonanze magnetiche cerebrali (MRI), usando l'Augmented Alzheimer MRI Dataset di Kaggle.

| Fase | Compito | Modelli confrontati |
| :--- | :--- | :--- |
| 1 | Due classi: sano o affetto | MLP di riferimento, ResNet-18 |
| 2 | Quattro classi: nessuna demenza, molto lieve, lieve, moderata | MLP, MobileNetV2, ResNet-18, ViT-B/16 (Vision Transformer) |

- Transfer learning, cioè riuso di reti già addestrate su immagini generiche, applicato alle architetture di visione, in PyTorch.
- Valutazione con precision, recall, F1 e matrici di confusione.
- App Streamlit: si carica una risonanza e si vedono le probabilità per ogni classe. Gira in locale, con i pesi già addestrati.

Problema nella valutazione. Il codice divide a caso in training, validation e test le immagini già aumentate: varianti della stessa immagine originale possono finire in insiemi diversi (*data leakage*). Per questo non riporto le accuratezze. La valutazione va rifatta separando le immagini originali prima dell'aumento, idealmente per paziente.

Progetto accademico, non uno strumento diagnostico.
