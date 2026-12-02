---
title: "SARS-CoV-2 mutation networks"
summary: "Graph-based analysis of virus mutations across clades: communities, frequent mutations, centrality and clustering."
course: "Data Mining and bachelor's thesis"
tags: ["Data Mining", "Python", "NetworkX", "Network analysis", "Clustering", "SARS-CoV-2"]
order: 9
---
Started as an **introductory project for the Data Mining course** and later developed into my **bachelor's thesis**. The goal is to study how SARS-CoV-2 mutations co-occur in the different variants (*clades*).

**The work**
- Reading the samples (collection date, clade, list of mutations) and building **one graph per clade**: nodes are mutations, and an edge weight is the number of times two mutations appear together.
- **Community detection** in each graph with the Louvain algorithm for weighted graphs.
- Comparison across clades to find groups of **frequent mutations shared** between them.
- **Centrality** measures, Spearman correlation and **hierarchical clustering**.
- Implemented in Python with NetworkX, pandas, scikit-learn, SciPy and seaborn.

**Materials.** The presentation is available here. The thesis text, the code and the data are not published: the data were provided as part of the course.
