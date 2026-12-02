---
title: "Successo musicale su Spotify e YouTube"
summary: "Analisi statistica e modelli di machine learning per capire quali fattori spiegano la popolarità dei brani, con un'analisi non supervisionata."
course: "Fondamenti di Analisi Dati e Laboratorio"
tags: ["Analisi dei dati", "Python", "scikit-learn", "Regressione logistica", "KNN", "PCA", "K-Means", "KDE"]
order: 10
---
Progetto del corso **Fondamenti di Analisi Dati e Laboratorio**, su un dataset di brani con statistiche di Spotify (stream e caratteristiche audio) e di YouTube (visualizzazioni, like, commenti). Il dataset è *Spotify and YouTube* su Kaggle.

L'obiettivo è duplice: **spiegare** quali variabili influenzano la popolarità di un brano e **prevedere** se un brano sarà un successo (*hit*).

**Il lavoro**
- Comprensione dei dati, pulizia e trasformazione logaritmica delle metriche social, molto asimmetriche.
- **Analisi esplorativa**: outlier, distribuzioni, test di indipendenza tra variabili categoriche.
- **Regressione lineare** per spiegare il numero di stream, con selezione a ritroso delle variabili.
- **Classificazione** di hit e flop con regressione logistica, LDA e QDA, e KNN, con grid search. Il KNN è il modello con i risultati migliori.
- **Analisi non supervisionata**: PCA per ridurre le dimensioni, K-Means e stima di densità (KDE) per cercare gruppi e casi anomali.

**Limite.** Le metriche di YouTube e Spotify misurano la stessa popolarità che il modello deve prevedere. Il risultato descrive quindi le relazioni tra queste metriche, non una previsione fatta prima che un brano abbia successo. Progetto didattico.
