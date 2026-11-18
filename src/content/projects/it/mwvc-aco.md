---
title: "Colonia di formiche per il Minimum Weight Vertex Cover"
summary: "Sviluppo, tuning e analisi sperimentale di un Max-Min Ant System per il problema MWVC."
tags: ["Metaeuristiche", "Python", "NumPy", "ILP", "Ant Colony Optimization"]
repo: "https://github.com/MaccarroneAlessia/MWVC-Optimization-HEMOL"
order: 5
---
Sviluppo, tuning e analisi sperimentale di un algoritmo metaeuristico basato su **Max-Min Ant System (MMAS)** per il **Minimum Weight Vertex Cover Problem**.

- Costruzione stocastica vettorizzata delle soluzioni con NumPy e pruning greedy.
- Valori di riferimento esatti da formulazione **ILP** e **rilassamento LP** (SciPy).
- Tuning dei parametri in due fasi (grid search, validazione multi-seed) con budget fisso di 20.000 valutazioni.
- Studi di ablazione e analisi di convergenza.
