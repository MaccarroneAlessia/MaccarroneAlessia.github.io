---
title: "Musical success on Spotify and YouTube"
summary: "Statistical analysis and machine learning models to understand which features are linked to song popularity, with an unsupervised part."
course: "Fundamentals of Data Analysis and Lab"
tags: ["Data analysis", "Python", "scikit-learn", "Logistic regression", "KNN", "PCA", "K-Means", "KDE"]
order: 10
---
A project for the course Fundamentals of Data Analysis and Lab. It uses a dataset of songs with Spotify statistics (streams and audio features) and YouTube statistics (views, likes, comments). The dataset is *Spotify and YouTube*, on Kaggle.

The goal has two parts: to understand which variables are linked to a song's popularity, and to try to predict whether a song will be a hit.

The project includes:
- Data cleaning and a log transformation of the social metrics, which have a few very high values and many low ones.
- Exploratory analysis: outliers, distributions, and tests of whether two categorical variables are related.
- Linear regression to explain the number of streams, removing the least useful variables one at a time (backward selection).
- Classification of hits and flops with logistic regression, LDA, QDA and KNN, tuned with grid search. KNN gave the best results.
- Unsupervised analysis: PCA to reduce the number of variables, K-Means to group songs, and kernel density estimation (KDE) to find unusual cases.

The main limit: YouTube and Spotify measure the same popularity the model tries to predict. The results show how these metrics are related, but they do not say whether a song will succeed before it does. The project is for learning.
