---
title: "Ottimizzatore memetico per il CVRP"
summary: "Algoritmo memetico ibrido basato su Artificial Immune Systems per il Capacitated Vehicle Routing Problem."
course: "Heuristics & Metaheuristics for Optimization & Learning"
tags: ["Metaeuristiche", "Java", "Python", "Streamlit", "Ottimizzazione"]
repo: "https://github.com/MaccarroneAlessia/Capacitated-Vehicle-Routing-Problem"
report: "https://github.com/MaccarroneAlessia/Capacitated-Vehicle-Routing-Problem/blob/main/doc/REPORT.md"
demo: "https://capacitated-vehicle-routing-problem-jgnez4bsdkxthgvrgfs9mk.streamlit.app/"
order: 4
---
Metaeuristica ibrida per il **Capacitated Vehicle Routing Problem**, scritta in **Java** per l'efficienza computazionale (budget rigoroso di 350.000 valutazioni di fitness in meno di 2 secondi). Analisi dei dati, studio statistico e visualizzazione interattiva sono sviluppati in **Python** (Jupyter Notebook e Streamlit).

- **Clonal Selection Algorithm**, metodo bio-ispirato basato sul sistema immunitario.
- **Inizializzazione intelligente:** il 20% della popolazione iniziale è generato con l'euristica Nearest Neighbor.
- **Large Neighborhood Search** (Ruin & Recreate) come operatore di iper-mutazione.
- Studio di ablazione dei componenti e demo online.
