---
title: "Metatranscriptomics pipeline"
summary: "Work in progress: a pipeline for metatranscriptomics data, from sequence reconstruction to comparing conditions."
tags: ["Bioinformatics", "Snakemake", "Docker", "GitHub Actions", "Salmon"]
repo: "https://github.com/MaccarroneAlessia/meta-trans-pipeline"
order: 3
---
Work in progress. The goal is a reproducible pipeline, meaning it gives the same results when rerun on the same data, and containerized, so it runs in Docker containers.

The pipeline will cover these steps:
- de novo assembly (rebuilding sequences without a reference genome);
- transcript quantification with Salmon;
- functional annotation with DIAMOND and the UniProt, COG and KEGG databases;
- differential expression analysis, which shows which genes are more or less active across groups of samples.

Tools: Snakemake, Docker and GitHub Actions.

The code is not published in the repository yet.
