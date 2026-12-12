---
title: "Peace vs War Journalism classifier"
summary: "An NLP tool that classifies articles and diplomatic statements: do they push a conflict toward escalation or de-escalation?"
tags: ["NLP", "Transformers", "Explainable AI", "Web Scraping"]
repo: "https://github.com/MaccarroneAlessia/peace-war-journalism-classifier"
order: 2
---
An NLP and deep learning framework that classifies news and diplomatic texts as War Journalism (which fuels escalation) or Peace Journalism (which favours de-escalation). The two categories come from the distinction proposed by Johan Galtung.

The code scrapes texts from URLs, fine-tunes a transformer model, validates results while accounting for class imbalance, and explains its predictions with explainable AI (XAI) methods.
