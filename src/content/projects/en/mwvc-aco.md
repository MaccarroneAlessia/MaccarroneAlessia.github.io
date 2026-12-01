---
title: "Ant Colony for Minimum Weight Vertex Cover"
summary: "Max-Min Ant System for the Minimum Weight Vertex Cover Problem, validated against an exact ILP solver."
course: "Heuristics & Metaheuristics for Optimization & Learning"
tags: ["Metaheuristics", "Ant Colony Optimization", "Python", "NumPy", "ILP", "Statistics"]
repo: "https://github.com/MaccarroneAlessia/MWVC-Optimization-HEMOL"
report: "https://github.com/MaccarroneAlessia/MWVC-Optimization-HEMOL/blob/main/doc/report.ipynb"
order: 5
---
Development, tuning and experimental analysis of a **Max-Min Ant System (MMAS)** for the **Minimum Weight Vertex Cover Problem**: given a vertex-weighted graph, find the lightest set of vertices that touches every edge. The problem is NP-hard, so an exact polynomial algorithm is not known and a metaheuristic is a natural choice.

**The algorithm**
- Pheromone on **vertices** instead of edges, which keeps the memory linear in the number of vertices.
- Construction guided by **Chvátal's heuristic** (uncovered edges gained per unit of weight).
- A **greedy pruning** step that removes redundant vertices from every solution before the pheromone is updated.
- A colony whose **size adapts to the graph** (from 5 ants on 20 vertices to 80 on 800).
- **Stagnation recovery** and a switch between iteration-best and global-best updates.
- Fixed budget of 20,000 function evaluations; parameters chosen by grid search and multi-seed validation.

**Results against the exact optimum**

Optima are computed by a script separate from the benchmark, using an ILP solver (HiGHS through `scipy.optimize.milp`).

| Instances | With a proven optimum | Optimum reached by the algorithm |
| :--- | :---: | :---: |
| 20 and 25 vertices | 30 of 30 | **30 of 30** |
| 100 vertices | 20 of 20 | **18 of 20** |
| 200 vertices | 10 of 20 | **8 of 10** |

On the 100- and 200-vertex instances with a proven optimum, the mean distance from the optimum is **below 0.1%** and the worst case is 1.35%.

**When the optimum is not available.** On the 10 instances with 200 vertices and 3,000 edges the solver hit its time limit; the ILP was not run on the 800-vertex instance. There, the comparison with the LP relaxation lower bound is not enough to measure the distance from the optimum, because the bound can be very loose: on the graphs with 100 vertices and 2,000 edges the algorithm finds the optimum in 10 cases out of 10, and that optimum is on average about 72% above the bound. On the 800-vertex instance the mean distance from the bound is about 58%.

**What matters most** (800-vertex instance)
- In the **ablation study** over 10 seeds, removing the pruning is what hurts most, followed by removing the pheromone and then the heuristic.
- In the first phase of the grid search (one seed), the best and worst parameter combinations are less than 0.5% apart.

**Limits of the analysis**
- A single run for each instance from 20 to 200 vertices.
- A single large instance, run 10 times and also used for tuning.
- The contribution of stagnation recovery is not measured: the ablation variant meant to disable it ran the same code as the full algorithm.
- Instances limited to the set provided by the course.
- No direct comparison with tabu search or iterated local search.

A full presentation is available below.
