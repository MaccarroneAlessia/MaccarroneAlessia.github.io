---
title: "Ant colony optimization for minimum weight vertex cover"
summary: "Max-Min Ant System for the minimum weight vertex cover problem, compared against exact solutions from an ILP solver."
course: "Heuristics & Metaheuristics for Optimization & Learning"
tags: ["Metaheuristics", "Ant Colony Optimization", "Python", "NumPy", "ILP", "Statistics"]
repo: "https://github.com/MaccarroneAlessia/MWVC-Optimization-HEMOL"
report: "https://github.com/MaccarroneAlessia/MWVC-Optimization-HEMOL/blob/main/doc/report.ipynb"
order: 5
---
A Max-Min Ant System (MMAS), an ant colony optimization algorithm, for the minimum weight vertex cover problem. Given a graph with weights on its vertices, the goal is to find the set of vertices with the lowest total weight that covers every edge. The problem is NP-hard: no fast exact algorithm is known, so metaheuristics are used. They look for good solutions without guaranteeing the optimum.

The algorithm includes:
- Pheromone (the trail that guides the ants) is placed on vertices rather than edges, so memory grows with the number of vertices.
- Solutions are built with Chvátal's heuristic: at each step, the vertex that covers the most uncovered edges per unit of weight is chosen.
- Before the pheromone update, a greedy pruning step removes redundant vertices from each solution.
- The colony grows with the graph: 5 ants on 20 vertices, 80 on 800.
- Stagnation recovery (when the colony keeps finding the same solutions), and a switch between iteration-best and global-best updates.
- A fixed budget of 20,000 evaluations per run. Parameters were chosen with grid search (a systematic trial of combinations) and multi-seed validation (repeated runs with different random seeds).

Results against the exact optimum. The optimum is computed by a separate script, using an ILP solver (HiGHS through `scipy.optimize.milp`).

| Instances | With a proven optimum | Optimum found by the algorithm |
| :--- | :---: | :---: |
| 20 and 25 vertices | 30 of 30 | 30 of 30 |
| 100 vertices | 20 of 20 | 18 of 20 |
| 200 vertices | 10 of 20 | 8 of 10 |

On the 100- and 200-vertex instances with a proven optimum, the average gap from the optimum is below 0.1%, and the worst gap is 1.35%.

When the optimum is not available. For the larger instances, the solver did not finish within the time limit (10 instances with 200 vertices and 3,000 edges), or it was not run (800 vertices). In these cases the reference is the lower bound from the linear relaxation, which can be far from the optimum. On 10 instances with 100 vertices and 2,000 edges, the algorithm finds the optimum in 10 cases out of 10, and that optimum is on average about 72% above the lower bound. On the 800-vertex instance, the algorithm's solution is on average about 58% above the lower bound.

What matters most in the 800-vertex instance:
- In the ablation study (one component is removed at a time and the result is measured), over 10 seeds, removing the pruning hurts the result most, followed by removing the pheromone and then the heuristic.
- In the first phase of the grid search, with one seed, the gap between the best and worst parameter combinations is under 0.5%.

Limits of the analysis:
- One run for each instance from 20 to 200 vertices.
- One large instance, run 10 times, is also the one used for tuning.
- The contribution of stagnation recovery is not measured: the ablation variant meant to disable it ran the same code as the full algorithm.
- The instances are only those provided by the course.
- No direct comparison with tabu search or iterated local search.

A full presentation is available below.
