---
title: "Alzheimer: classificazione da dati clinici"
summary: "Confronto di modelli di machine learning su dati demografici, cognitivi e volumetrici, con una demo Streamlit."
course: "Machine Learning"
tags: ["Machine Learning", "Python", "scikit-learn", "Random Forest", "SVM", "Streamlit"]
order: 0.7
---
**Progetto di gruppo** con Martina Brancaforte: classificare i casi in tre categorie (*nondemented*, *demented*, *converted*) a partire da dati tabellari demografici, cognitivi e ricavati dalla risonanza magnetica. Il dataset è *Alzheimer Features*, disponibile su Kaggle e derivato dallo studio OASIS (373 righe).

**Il lavoro**
- Analisi esplorativa dei dati e preprocessing, con imputazione dei valori mancanti.
- Il **CDR** (*Clinical Dementia Rating*), una valutazione clinica della gravità, è **escluso** dalle variabili usate dal modello.
- Confronto tra albero decisionale, Random Forest, SVM, k-NN, regressione logistica e classificatore SGD, con grid search e validazione incrociata stratificata.
- Una demo interattiva in **Streamlit**.

**Risultato.** Il modello migliore è una Random Forest, con l'**82,7%** di accuratezza su un test di 75 righe.

**Limite.** I dati sembrano contenere più visite delle stesse persone, ma non c'è un identificativo del soggetto e la divisione è casuale: visite della stessa persona possono trovarsi sia in addestramento sia in test. Il risultato è quindi **probabilmente ottimistico**.

Il codice è in un repository privato. Progetto accademico: non è uno strumento diagnostico.
