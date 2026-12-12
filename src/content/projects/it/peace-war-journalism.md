---
title: "Classificatore di Peace e War Journalism"
summary: "Strumento NLP che classifica articoli e comunicati diplomatici: spingono verso l'escalation di un conflitto o verso la de-escalation?"
tags: ["NLP", "Transformer", "Explainable AI", "Web Scraping"]
repo: "https://github.com/MaccarroneAlessia/peace-war-journalism-classifier"
order: 2
---
Framework di NLP e deep learning per classificare testi giornalistici e diplomatici come War Journalism (che favorisce l'escalation del conflitto) o Peace Journalism (che favorisce la de-escalation). La distinzione è quella proposta da Johan Galtung.

Il codice raccoglie i testi da un URL (web scraping), mette a punto (fine-tuning) un modello transformer, valida tenendo conto dello sbilanciamento delle classi e spiega le predizioni con metodi di explainable AI (XAI).
