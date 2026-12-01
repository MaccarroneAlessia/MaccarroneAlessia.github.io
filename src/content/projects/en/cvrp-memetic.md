---
title: "CVRP Memetic Optimizer"
summary: "Hybrid memetic algorithm based on Artificial Immune Systems for the Capacitated Vehicle Routing Problem."
course: "Heuristics & Metaheuristics for Optimization & Learning"
tags: ["Metaheuristics", "Java", "Python", "Streamlit", "Optimization"]
repo: "https://github.com/MaccarroneAlessia/Capacitated-Vehicle-Routing-Problem"
report: "https://github.com/MaccarroneAlessia/Capacitated-Vehicle-Routing-Problem/blob/main/doc/REPORT.md"
demo: "https://capacitated-vehicle-routing-problem-jgnez4bsdkxthgvrgfs9mk.streamlit.app/"
order: 4
---
A hybrid metaheuristic for the **Capacitated Vehicle Routing Problem**, written in **Java** for computational efficiency (strict budget of 350,000 fitness evaluations in under 2 seconds). Data analysis, statistical study and interactive visualization were developed in **Python** (Jupyter Notebook and Streamlit).

- **Clonal Selection Algorithm**, a bio-inspired method based on the immune system.
- **Smart initialization:** 20% of the initial population built with the Nearest Neighbor heuristic.
- **Large Neighborhood Search** (Ruin & Recreate) as hyper-mutation operator.
- Ablation study of the components and a live demo.
