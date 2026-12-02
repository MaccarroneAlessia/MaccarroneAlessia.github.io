---
title: "Musical success on Spotify and YouTube"
summary: "Statistical analysis and machine learning models to understand which factors explain song popularity, with an unsupervised analysis."
course: "Fundamentals of Data Analysis and Lab"
tags: ["Data analysis", "Python", "scikit-learn", "Logistic regression", "KNN", "PCA", "K-Means", "KDE"]
order: 10
---
Project for the course **Fundamentals of Data Analysis and Lab**, on a dataset of songs with Spotify statistics (streams and audio features) and YouTube statistics (views, likes, comments). The dataset is *Spotify and YouTube* on Kaggle.

The goal is twofold: to **explain** which variables influence a song's popularity and to **predict** whether a song will be a hit.

**The work**
- Data understanding, cleaning and log transformation of the highly skewed social metrics.
- **Exploratory analysis**: outliers, distributions, independence tests between categorical variables.
- **Linear regression** to explain the number of streams, with backward selection of variables.
- **Classification** of hits and flops with logistic regression, LDA, QDA and KNN, using grid search. KNN gives the best results.
- **Unsupervised analysis**: PCA for dimensionality reduction, K-Means and kernel density estimation (KDE) to look for groups and unusual cases.

**Limit.** The YouTube and Spotify metrics measure the same popularity the model is meant to predict. The result therefore describes the relationships between these metrics, not a prediction made before a song succeeds. Academic project.
