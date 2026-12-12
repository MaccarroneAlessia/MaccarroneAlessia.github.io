---
title: "Algoritmo memetico per il CVRP"
summary: "Algoritmo memetico che unisce idee dai sistemi immunitari artificiali per risolvere il problema di instradamento di veicoli con capacità (CVRP)."
course: "Heuristics & Metaheuristics for Optimization & Learning"
tags: ["Metaeuristiche", "Java", "Python", "Streamlit", "Ottimizzazione"]
repo: "https://github.com/MaccarroneAlessia/Capacitated-Vehicle-Routing-Problem"
report: "https://github.com/MaccarroneAlessia/Capacitated-Vehicle-Routing-Problem/blob/main/doc/REPORT.md"
demo: "https://capacitated-vehicle-routing-problem-jgnez4bsdkxthgvrgfs9mk.streamlit.app/"
order: 4
---
Metaeuristica ibrida per il Capacitated Vehicle Routing Problem (CVRP), scritta in Java per la velocità: il budget è di 350.000 valutazioni della funzione di fitness, da eseguire in meno di 2 secondi. Analisi dei dati, studio statistico e visualizzazione interattiva sono in Python (Jupyter Notebook e Streamlit).

- Clonal Selection Algorithm: un metodo ispirato al sistema immunitario.
- Inizializzazione: il 20% della popolazione iniziale è costruito con l'euristica del vicino più prossimo (Nearest Neighbor).
- Large Neighborhood Search (Ruin & Recreate) come operatore di iper-mutazione.
- Studio di ablazione dei componenti (si toglie un pezzo alla volta per misurarne l'effetto) e demo online.
