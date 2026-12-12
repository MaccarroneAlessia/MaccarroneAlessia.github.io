---
title: "Ant Colony Optimization per la copertura minima di vertici pesati"
summary: "Ant Colony Optimization (Max-Min Ant System) per la copertura minima di vertici pesati, confrontata con le soluzioni esatte di un solutore ILP (programmazione lineare intera)."
course: "Heuristics & Metaheuristics for Optimization & Learning"
tags: ["Metaeuristiche", "Ant Colony Optimization", "Python", "NumPy", "ILP", "Statistica"]
repo: "https://github.com/MaccarroneAlessia/MWVC-Optimization-HEMOL"
report: "https://github.com/MaccarroneAlessia/MWVC-Optimization-HEMOL/blob/main/doc/report.ipynb"
order: 5
---
Sviluppo, messa a punto e analisi sperimentale di un Max-Min Ant System (MMAS), un algoritmo di Ant Colony Optimization, per il Minimum Weight Vertex Cover Problem: dato un grafo con pesi sui vertici, si cerca l'insieme di vertici di peso minimo che copre ogni arco. Il problema è NP-difficile, quindi non si conosce un algoritmo esatto veloce: per questo si usano metaeuristiche, metodi che cercano buone soluzioni senza garantire l'ottimo.

L'algoritmo include:
- Il feromone (la traccia che orienta le formiche) è depositato sui vertici invece che sugli archi, così la memoria cresce con il numero di vertici.
- Le soluzioni sono costruite con l'euristica di Chvátal: a ogni passo si sceglie il vertice che copre più archi ancora scoperti, per unità di peso.
- Un passo di pruning greedy (una rimozione golosa) toglie i vertici ridondanti da ogni soluzione prima di aggiornare il feromone.
- La colonia cresce con il grafo: da 5 formiche su 20 vertici a 80 su 800.
- Recupero dalla stagnazione (quando la colonia trova sempre le stesse soluzioni), e passaggio tra aggiornamento con la migliore soluzione dell'iterazione (iteration-best) e con la migliore finora (global-best).
- Budget fisso di 20.000 valutazioni per esecuzione; parametri scelti con grid search (prova sistematica di più combinazioni) e multi-seed validation (ripetizione con più semi casuali).

Risultati rispetto all'ottimo esatto. L'ottimo è calcolato da uno script separato dal benchmark, con un solutore ILP (HiGHS tramite `scipy.optimize.milp`).

| Istanze | Con ottimo dimostrato | Ottimo trovato dall'algoritmo |
| :--- | :---: | :---: |
| 20 e 25 vertici | 30 su 30 | 30 su 30 |
| 100 vertici | 20 su 20 | 18 su 20 |
| 200 vertici | 10 su 20 | 8 su 10 |

Sulle istanze da 100 e 200 vertici con ottimo dimostrato, lo scarto medio dall'ottimo è inferiore allo 0,1% e quello peggiore è dell'1,35%.

Quando l'ottimo non è disponibile. Per le istanze più grandi il solutore non ha chiuso il calcolo nel tempo limite (10 istanze da 200 vertici e 3.000 archi) o non è stato eseguito (800 vertici). In questi casi il riferimento è il limite inferiore del rilassamento lineare, che però può essere molto lontano dall'ottimo. Su 10 istanze da 100 vertici e 2.000 archi l'algoritmo trova l'ottimo in 10 casi su 10, e quell'ottimo è in media circa il 72% sopra il limite inferiore. Sull'istanza da 800 vertici lo scarto medio dal limite inferiore è di circa il 58%.

Cosa conta di più nell'istanza da 800 vertici:
- Nello studio di ablazione (si toglie una componente alla volta e si misura il risultato), su 10 seed (semi casuali), togliere il pruning peggiora di più il risultato, seguito dal feromone e poi dall'euristica.
- Nella prima fase della grid search, con un solo seed, la differenza tra la combinazione migliore e la peggiore è sotto lo 0,5%.

Limiti dell'analisi:
- Una sola esecuzione per ciascuna istanza da 20 a 200 vertici.
- Un'unica istanza grande, eseguita 10 volte, è anche quella usata per il tuning.
- Il contributo del recupero dalla stagnazione non è misurato: la variante dell'ablazione che doveva disattivarlo eseguiva lo stesso codice dell'algoritmo completo.
- Le istanze sono solo quelle fornite dal corso.
- Non ci sono confronti diretti con tabu search e iterated local search.

Qui sotto c'è la presentazione completa.
