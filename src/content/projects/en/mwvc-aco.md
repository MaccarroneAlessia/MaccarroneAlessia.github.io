---
title: "Ant Colony for Minimum Weight Vertex Cover"
summary: "Development, tuning and experimental analysis of a Max-Min Ant System for the MWVC problem."
tags: ["Metaheuristics", "Python", "NumPy", "ILP", "Ant Colony Optimization"]
repo: "https://github.com/MaccarroneAlessia/MWVC-Optimization-HEMOL"
order: 5
---
Development, tuning and experimental analysis of an advanced metaheuristic based on the **Max-Min Ant System (MMAS)** for the **Minimum Weight Vertex Cover Problem**.

- Vectorized stochastic solution construction with NumPy and a greedy pruning step.
- Exact reference values from an **ILP** formulation and **LP relaxation** (SciPy).
- Two-phase parameter tuning (grid search, multi-seed validation) under a fixed budget of 20,000 function evaluations.
- Ablation studies and convergence analysis.
