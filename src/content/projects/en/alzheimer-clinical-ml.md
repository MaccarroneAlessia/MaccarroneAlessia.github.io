---
title: "Alzheimer's: classification from clinical data"
summary: "Comparison of six machine learning models that classify three clinical groups from demographic, cognitive and MRI-derived data. Best result: 82.7% accuracy."
course: "Machine Learning"
tags: ["Machine Learning", "Python", "scikit-learn", "Random Forest", "SVM", "Streamlit"]
order: 0.7
---
Team project with Martina Brancaforte. The goal is to classify cases into three groups (*nondemented*, *demented*, *converted*) using tabular demographic, cognitive and MRI-derived data. The dataset is *Alzheimer Features*, from Kaggle, and it comes from the OASIS study (373 rows).

The project includes:
- Exploratory analysis and preprocessing, including imputation of missing values.
- The CDR (*Clinical Dementia Rating*, a clinical severity score) is left out of the model's features.
- Six models compared: decision tree, Random Forest, SVM, k-NN, logistic regression and SGD. Tuned with grid search and stratified cross-validation.
- An interactive demo built with Streamlit.

The best model is a Random Forest, with 82.7% accuracy on a test set of 75 rows.

Limitation: the data seem to include several visits from the same people, but there is no subject ID and the split is random. Visits from one person can end up in both the training and test sets, so the result is probably optimistic.

The code is in a private repository. This is an academic project, not a diagnostic tool.
