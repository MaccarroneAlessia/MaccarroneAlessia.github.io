---
title: "Multi-source Domain Adaptation per il riconoscimento di azioni"
summary: "Riconoscimento di azioni nei video: il modello impara da HMDB-51 e UCF-101, che hanno le etichette, e si adatta a un sottoinsieme di Kinetics-400 che non le ha, con un metodo di Domain Adaptation avversariale."
course: "Deep Learning Advanced Models and Methods (Track 9, team DataLost)"
tags: ["Deep Learning", "Domain Adaptation", "PyTorch", "Video", "I3D", "HPC / SLURM"]
repo: "https://github.com/MaccarroneAlessia/DomainAdaptation-Track9-DataLost"
report: "https://github.com/MaccarroneAlessia/DomainAdaptation-Track9-DataLost/blob/main/docs/REPORT.md"
presentation: "https://github.com/MaccarroneAlessia/DomainAdaptation-Track9-DataLost/blob/main/docs/Presentazione%20-%20DataLost%20UDA%20per%20il%20riconoscimento%20di%20azioni%20umane%20su%20video.pdf"
order: 0
---
Riconoscimento di azioni in video senza etichette: il modello lavora su un sottoinsieme non etichettato di Kinetics-400 e impara da due dataset etichettati, HMDB-51 e UCF-101, su 11 classi condivise.

Il metodo, in breve:
- Le feature sono estratte una sola volta con una rete I3D (ResNet-50 inflated a 3D), pretrained su ImageNet e lasciata congelata, poi salvate su disco: il training lavora su vettori compatti invece che sui video.
- Un encoder condiviso, un classificatore per ogni sorgente e un domain discriminator, cioè una rete che prova a capire da quale dataset arriva un video. Il discriminatore è addestrato con un Gradient Reversal Layer, che inverte il gradiente così l'encoder impara feature che non rivelano il dataset d'origine (implementato come `torch.autograd.Function` personalizzata).
- Nella predizione, un ensemble dinamico pesato per confidenza combina le due sorgenti.
- Training ed estrazione delle feature sono pensati per un cluster con SLURM (gestore dei job) e Apptainer (container).

Risultati, con accuratezza sul target e backbone ImageNet:

| Modello | Accuratezza |
| :--- | :---: |
| Baseline source-only, senza Domain Adaptation | 0.667 |
| Domain Adaptation multi-sorgente, peso della parte avversariale 1.0 | 0.713 |
| Domain Adaptation multi-sorgente + bilanciamento delle classi | 0.759 |

- Un primo backbone pretrained su Kinetics-400 portava la baseline a 0.756: il target è un sottoinsieme di Kinetics, quindi il risultato era gonfiato dal pretraining. Passando a un backbone ImageNet la valutazione è diventata valida. Il problema è stato individuato e corretto.
- Con entrambe le sorgenti l'accuratezza è 0.713, contro 0.419 con HMDB-51 da sola e 0.690 con UCF-101 da sola. Rispetto a UCF-101 il vantaggio è di circa due punti.
- Ridurre la classe più frequente, `walk`, da 548 a 150 clip ha migliorato l'accuratezza e ha dato alle due sorgenti lo stesso peso (0.50 / 0.50).

Progetto di gruppo con Jhoannis Caccamo e Matteo Vullo. Il mio contributo: training e valutazione, individuazione del problema di data leakage e lettura delle metriche.
