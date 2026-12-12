---
title: "Successo musicale su Spotify e YouTube"
summary: "Analisi statistica e modelli di machine learning per capire quali caratteristiche vanno insieme alla popolarità dei brani, con una parte di analisi non supervisionata."
course: "Fondamenti di Analisi Dati e Laboratorio"
tags: ["Analisi dei dati", "Python", "scikit-learn", "Regressione logistica", "KNN", "PCA", "K-Means", "KDE"]
order: 10
---
Progetto del corso Fondamenti di Analisi Dati e Laboratorio, su un dataset di brani con statistiche di Spotify (stream e caratteristiche audio) e di YouTube (visualizzazioni, like, commenti). Il dataset è *Spotify and YouTube*, su Kaggle.

L'obiettivo è duplice: capire quali variabili sono legate alla popolarità di un brano, e provare a prevedere se un brano sarà un successo (*hit*).

Il progetto include:
- Pulizia dei dati e trasformazione logaritmica delle metriche social, che hanno pochi valori molto alti e molti bassi.
- Analisi esplorativa: valori anomali (outlier), distribuzioni, test di indipendenza tra variabili categoriche.
- Regressione lineare per spiegare il numero di stream, con selezione all'indietro delle variabili.
- Classificazione di hit e flop con regressione logistica, LDA, QDA e KNN, con grid search. Il KNN è il modello con i risultati migliori.
- Analisi non supervisionata: PCA per ridurre le dimensioni, K-Means e density estimation (KDE) per cercare gruppi e casi anomali.

Il limite principale: YouTube e Spotify misurano la stessa popolarità che il modello prova a prevedere. Il risultato mostra quindi come sono collegate queste metriche, ma non dice se un brano avrà successo prima di averlo. Il progetto è didattico.
