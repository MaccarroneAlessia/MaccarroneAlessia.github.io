---
title: "Reti di mutazioni di SARS-CoV-2"
summary: "Analisi con grafi delle mutazioni del virus nei diversi clade: comunità, mutazioni frequenti, centralità e clustering."
course: "Data Mining e tesi triennale"
tags: ["Data Mining", "Python", "NetworkX", "Analisi di reti", "Clustering", "SARS-CoV-2"]
order: 9
---
Nato come **progetto introduttivo al corso di Data Mining** e poi sviluppato come **lavoro di tesi triennale**. L'obiettivo è studiare come le mutazioni del virus SARS-CoV-2 compaiono insieme nelle diverse varianti (*clade*).

**Il lavoro**
- Lettura dei campioni (data di raccolta, clade, elenco di mutazioni) e costruzione di **un grafo per ogni clade**: i nodi sono mutazioni, il peso di un arco è il numero di volte in cui due mutazioni compaiono insieme.
- Ricerca di **comunità** in ogni grafo con l'algoritmo di Louvain per grafi pesati.
- Confronto tra clade diversi per individuare gruppi di mutazioni **frequenti e in comune**.
- Misure di **centralità**, correlazione di Spearman e **clustering gerarchico**.
- Implementato in Python con NetworkX, pandas, scikit-learn, SciPy e seaborn.

**Materiali.** Qui è disponibile la presentazione. Il testo della tesi, il codice e i dati non sono pubblicati: i dati sono stati forniti nell'ambito del corso.
