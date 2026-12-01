---
title: "Colonia di formiche per il Minimum Weight Vertex Cover"
summary: "Max-Min Ant System per il Minimum Weight Vertex Cover Problem, validato con un solutore ILP esatto."
course: "Heuristics & Metaheuristics for Optimization & Learning"
tags: ["Metaeuristiche", "Ant Colony Optimization", "Python", "NumPy", "ILP", "Statistica"]
repo: "https://github.com/MaccarroneAlessia/MWVC-Optimization-HEMOL"
report: "https://github.com/MaccarroneAlessia/MWVC-Optimization-HEMOL/blob/main/doc/report.ipynb"
order: 5
---
Sviluppo, tuning e analisi sperimentale di un **Max-Min Ant System (MMAS)** per il **Minimum Weight Vertex Cover Problem**: dato un grafo con pesi sui vertici, trovare l'insieme di vertici di peso minimo che tocca ogni arco. Il problema è NP-difficile, quindi non si conosce un algoritmo esatto polinomiale e una metaeuristica è una scelta naturale.

**L'algoritmo**
- Feromone sui **vertici** invece che sugli archi, così la memoria resta lineare nel numero di vertici.
- Costruzione guidata dall'**euristica di Chvátal** (archi scoperti guadagnati per unità di peso).
- Un passo di **pruning greedy** che elimina i vertici ridondanti da ogni soluzione prima di aggiornare il feromone.
- Una colonia con **dimensione adattiva** al grafo (da 5 formiche su 20 vertici a 80 su 800).
- **Recupero dalla stagnazione** e passaggio tra aggiornamento con iteration-best e global-best.
- Budget fisso di 20.000 valutazioni; parametri scelti con grid search e validazione multi-seed.

**Risultati rispetto all'ottimo esatto**

L'ottimo è calcolato da uno script separato dal benchmark, con un solutore ILP (HiGHS tramite `scipy.optimize.milp`).

| Istanze | Con ottimo dimostrato | Ottimo raggiunto dall'algoritmo |
| :--- | :---: | :---: |
| 20 e 25 vertici | 30 su 30 | **30 su 30** |
| 100 vertici | 20 su 20 | **18 su 20** |
| 200 vertici | 10 su 20 | **8 su 10** |

Sulle istanze da 100 e 200 vertici con ottimo dimostrato, lo scarto medio dall'ottimo è **inferiore allo 0,1%** e quello peggiore è dell'1,35%.

**Quando l'ottimo non è disponibile.** Sulle 10 istanze da 200 vertici e 3.000 archi il solutore ha raggiunto il limite di tempo; sull'istanza da 800 vertici l'ILP non è stato eseguito. In questi casi il confronto con il lower bound del rilassamento LP non basta a misurare la distanza dall'ottimo, perché il bound può essere molto lasco: sui grafi da 100 vertici e 2.000 archi l'algoritmo trova l'ottimo in 10 casi su 10, e quell'ottimo è in media circa il 72% sopra il bound. Sull'istanza da 800 vertici lo scarto medio dal bound è di circa il 58%.

**Cosa conta di più** (istanza da 800 vertici)
- Nello **studio di ablazione** su 10 seed, togliere il pruning è ciò che peggiora di più il risultato, seguito dalla rimozione del feromone e poi dell'euristica.
- Nella prima fase della grid search (un seed), tra la combinazione di parametri migliore e la peggiore c'è meno dello 0,5%.

**Limiti dell'analisi**
- Una sola esecuzione per ciascuna istanza da 20 a 200 vertici.
- Una sola istanza grande, eseguita 10 volte e usata anche per il tuning.
- Il contributo del recupero dalla stagnazione non è misurato: la variante dell'ablazione che doveva disattivarlo eseguiva lo stesso codice dell'algoritmo completo.
- Istanze limitate a quelle fornite dal corso.
- Nessun confronto diretto con tabu search e iterated local search.

Qui sotto c'è la presentazione completa.
