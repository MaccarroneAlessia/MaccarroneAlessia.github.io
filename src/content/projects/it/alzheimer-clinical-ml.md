---
title: "Alzheimer: classificazione da dati clinici"
summary: "Confronto di sei modelli di machine learning per classificare tre gruppi clinici con dati demografici, cognitivi e di risonanza magnetica. Miglior risultato: 82,7% di accuratezza."
course: "Machine Learning"
tags: ["Machine Learning", "Python", "scikit-learn", "Random Forest", "SVM", "Streamlit"]
order: 0.7
---
Progetto di gruppo con Martina Brancaforte. L'obiettivo è classificare i casi in tre gruppi (*nondemented*, *demented*, *converted*) usando dati tabellari demografici, cognitivi e ricavati dalla risonanza magnetica. Il dataset è *Alzheimer Features*, su Kaggle, derivato dallo studio OASIS (373 righe).

Il progetto include:
- Analisi esplorativa e preprocessing, con imputazione dei valori mancanti.
- Il CDR (*Clinical Dementia Rating*, una valutazione clinica della gravità) è escluso dalle variabili del modello.
- Confronto tra sei modelli: decision tree, Random Forest, SVM, k-NN, regressione logistica e classificatore SGD, con grid search e stratified cross-validation.
- Una demo interattiva in Streamlit.

Il modello migliore è una Random Forest, con l'82,7% di accuratezza su un test di 75 righe.

Limite: i dati sembrano contenere più visite della stessa persona, ma non c'è un identificativo del soggetto e la divisione è casuale. Visite della stessa persona possono quindi finire sia nel training sia nel test: il risultato è probabilmente ottimistico.

Il codice è in un repository privato. È un progetto accademico, non uno strumento diagnostico.
