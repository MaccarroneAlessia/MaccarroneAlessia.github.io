---
title: "Metatranscriptomics Pipeline"
summary: "Work in progress: a pipeline for metatranscriptomics data analysis, from de novo assembly to differential expression."
tags: ["Bioinformatics", "Snakemake", "Docker", "GitHub Actions", "Salmon"]
repo: "https://github.com/MaccarroneAlessia/meta-trans-pipeline"
order: 3
---
**Work in progress.** The goal is a reproducible, containerized pipeline for the analysis of metatranscriptomics data.

**Steps the pipeline is meant to cover**
- de novo assembly;
- transcript quantification (Salmon);
- functional mapping (DIAMOND/UniProt, COG, KEGG);
- differential expression analysis.

**Working tools:** Snakemake, Docker and GitHub Actions.

The code is not published in the repository yet.
