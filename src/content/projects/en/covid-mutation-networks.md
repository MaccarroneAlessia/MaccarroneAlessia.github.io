---
title: "SARS-CoV-2 mutation networks"
summary: "Graph-based analysis of virus mutations across clades: communities, frequent mutations, centrality and clustering."
course: "Data Mining and bachelor's thesis"
tags: ["Data Mining", "Python", "NetworkX", "Network analysis", "Clustering", "SARS-CoV-2"]
order: 9
---
It started as an introductory project for the Data Mining course and later became my bachelor's thesis. The goal is to study how SARS-CoV-2 mutations appear together in the different clades (groups of genetically related viruses).

The project includes:
- Reading the samples (collection date, clade, list of mutations) and building one graph per clade. Nodes are mutations, and an edge weight is the number of times two mutations appear together.
- Community detection in each graph with the Louvain algorithm for weighted graphs.
- Comparison across clades to find groups of frequent mutations shared between them.
- Centrality measures, Spearman correlation and hierarchical clustering.
- Implementation in Python with NetworkX, pandas, scikit-learn, SciPy and seaborn.

The thesis text, the code and the data are not published. The data were provided as part of the course.
