---
title: "Pipeline di metatrascrittomica"
summary: "Progetto in corso: una pipeline per analizzare dati di metatrascrittomica, dalla ricostruzione delle sequenze al confronto tra condizioni."
tags: ["Bioinformatica", "Snakemake", "Docker", "GitHub Actions", "Salmon"]
repo: "https://github.com/MaccarroneAlessia/meta-trans-pipeline"
order: 3
---
Progetto in corso. L'obiettivo è una pipeline riproducibile, che dia gli stessi risultati se rifatta sugli stessi dati, e containerizzata, cioè eseguibile in container Docker.

La pipeline dovrà coprire questi passi:
- de novo assembly (ricostruzione delle sequenze senza un genoma di riferimento);
- quantificazione dei trascritti con Salmon;
- assegnazione di funzioni con DIAMOND e le banche dati UniProt, COG e KEGG;
- analisi dell'espressione differenziale, cioè quali geni sono più o meno attivi tra gruppi di campioni.

Strumenti: Snakemake, Docker e GitHub Actions.

Il codice non è ancora pubblicato nel repository.
