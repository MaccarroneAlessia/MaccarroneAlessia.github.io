---
title: "Memetic algorithm for the CVRP"
summary: "A memetic algorithm that combines ideas from artificial immune systems to solve the Capacitated Vehicle Routing Problem (CVRP)."
course: "Heuristics & Metaheuristics for Optimization & Learning"
tags: ["Metaheuristics", "Java", "Python", "Streamlit", "Optimization"]
repo: "https://github.com/MaccarroneAlessia/Capacitated-Vehicle-Routing-Problem"
report: "https://github.com/MaccarroneAlessia/Capacitated-Vehicle-Routing-Problem/blob/main/doc/REPORT.md"
demo: "https://capacitated-vehicle-routing-problem-jgnez4bsdkxthgvrgfs9mk.streamlit.app/"
order: 4
---
A hybrid metaheuristic for the Capacitated Vehicle Routing Problem (CVRP). It is written in Java for speed: the budget is 350,000 fitness evaluations, to be run in under 2 seconds. Data analysis, the statistical study and the interactive visualization are in Python (Jupyter Notebook and Streamlit).

- Clonal Selection Algorithm, a method inspired by the immune system.
- Initialization: 20% of the starting population is built with the Nearest Neighbor heuristic.
- Large Neighborhood Search (Ruin & Recreate) as a hyper-mutation operator.
- An ablation study of the components (removing one piece at a time to measure its effect), and a live demo.
