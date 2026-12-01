---
title: "Alzheimer's: classification from clinical data"
summary: "A comparison of machine learning models on demographic, cognitive and volumetric data, with a Streamlit demo."
course: "Machine Learning"
tags: ["Machine Learning", "Python", "scikit-learn", "Random Forest", "SVM", "Streamlit"]
order: 0.7
---
**Team project** with Martina Brancaforte: classifying cases into three categories (*nondemented*, *demented*, *converted*) from tabular demographic, cognitive and MRI-derived data. The dataset is *Alzheimer Features*, available on Kaggle and derived from the OASIS study (373 rows).

**The work**
- Exploratory data analysis and preprocessing, with imputation of missing values.
- The **CDR** (*Clinical Dementia Rating*), a clinical assessment of severity, is **excluded** from the variables used by the model.
- Comparison of decision tree, Random Forest, SVM, k-NN, logistic regression and SGD classifier, with grid search and stratified cross-validation.
- An interactive **Streamlit** demo.

**Result.** The best model is a Random Forest, with **82.7%** accuracy on a test set of 75 rows.

**Limit.** The data appear to contain several visits of the same people, but there is no subject identifier and the split is random: visits of the same person can be in both training and test sets. The result is therefore **probably optimistic**.

The code is in a private repository. Academic project: it is not a diagnostic tool.
