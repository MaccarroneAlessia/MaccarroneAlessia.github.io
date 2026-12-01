---
title: "Multi-source Domain Adaptation per il riconoscimento di azioni"
summary: "Domain adaptation avversariale multi-sorgente da HMDB-51 e UCF-101 verso un sottoinsieme non etichettato di Kinetics-400."
course: "Deep Learning Advanced Models and Methods (Track 9, team DataLost)"
tags: ["Deep Learning", "Domain Adaptation", "PyTorch", "Video", "I3D", "HPC / SLURM"]
repo: "https://github.com/MaccarroneAlessia/DomainAdaptation-Track9-DataLost"
report: "https://github.com/MaccarroneAlessia/DomainAdaptation-Track9-DataLost/blob/main/docs/REPORT.md"
presentation: "https://github.com/MaccarroneAlessia/DomainAdaptation-Track9-DataLost/blob/main/docs/Presentazione%20-%20DataLost%20UDA%20per%20il%20riconoscimento%20di%20azioni%20umane%20su%20video.pdf"
order: 0
---
Riconoscimento di azioni su un **dominio target non etichettato** (un sottoinsieme di Kinetics-400), apprendendo da due dataset sorgente etichettati (HMDB-51 e UCF-101) su un insieme chiuso di 11 classi condivise.

**Metodo**
- Feature estratte una sola volta con un backbone **ResNet-50 inflated a 3D (I3D) pre-addestrato su ImageNet** e congelato, poi salvate su disco: il training lavora su embedding leggeri invece che su video grezzi.
- Encoder condiviso, un classificatore per ogni sorgente e un **discriminatore di dominio** addestrato con un **Gradient Reversal Layer** (`torch.autograd.Function` personalizzata).
- **Ensemble dinamico pesato per confidenza** che bilancia le due sorgenti in inferenza.
- Training ed estrazione delle feature pensati per un cluster con SLURM e Apptainer.

**Risultati** (accuracy sul target, backbone ImageNet)

| Modello | Accuracy |
| :--- | :---: |
| Baseline source-only (senza adattamento) | 0.667 |
| DA multi-sorgente, peso avversariale 1.0 | 0.713 |
| DA multi-sorgente + bilanciamento delle classi | **0.759** |

- **Data leakage individuato e corretto.** Un primo backbone pre-addestrato su Kinetics-400 gonfiava la baseline a 0.756, perché il target è un sottoinsieme di Kinetics, e nascondeva il vero domain shift. Il passaggio a un backbone ImageNet ha dato una valutazione onesta.
- **Il multi-sorgente aiuta:** HMDB-51 da solo arriva a 0.419 e UCF-101 da solo a 0.690, contro 0.713 con entrambi.
- **Sbilanciamento delle classi:** il sottocampionamento della classe dominante `walk` (da 548 a 150 clip) ha migliorato l'accuracy e reso equo il contributo delle due sorgenti (0.50 / 0.50).

**Progetto di gruppo** con Jhoannis Caccamo e Matteo Vullo. Il mio contributo: training e valutazione, individuazione del problema di data leakage e interpretazione delle metriche.
