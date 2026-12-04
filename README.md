
# Customer Churn & ML Evaluation Pipeline (`da-01-churn`)

> **Portfolio & Practice Note**: This repository is a practice project developed to build hands-on proficiency in machine learning workflows, binary classification pipelines, and statistical model evaluation using R.

---

## Overview

This project simulates an end-to-end Data Analytics and Machine Learning pipeline designed to predict customer churn in a telecommunications dataset. 

It covers the complete workflow from raw data creation and feature engineering to fitting a **Binomial Logistic Regression** model and evaluating its classification performance.

## What The Program Does

1. **Synthetic Data Generation**: Simulates subscriber records including tenure, contract types, monthly charges, technical support status, and churn labels.
2. **Data Cleaning & Feature Engineering**: Converted character features to factors and created an engineered feature (`total_charges_est = tenure_months * monthly_charges`).
3. **Stratified Data Partitioning**: Uses `caret::createDataPartition` on the target outcome (`churn`) to split data into an 80% training set and a 20% testing set while maintaining class balance.
4. **Predictive Modeling**: Fits a Generalized Linear Model (`glm`) using the binomial link function to estimate churn probabilities.
5. **Model Evaluation**: Generates a confusion matrix to compute model accuracy and sensitivity, and calculates the Area Under the ROC Curve (AUC) using the `pROC` package.

---

## Tech Stack & Libraries

- **Language**: R (v4.x+)
- **IDE**: Positron / RStudio
- **Core Packages**:
  - `tidyverse`: Data manipulation and transformations (`dplyr`, `tibble`)
  - `caret`: Data splitting and confusion matrix evaluation
  - `pROC`: ROC curve calculation and AUC scoring

---

## How to Run

### Prerequisites
Install the required packages in your R Console:

```R
install.packages(c("tidyverse", "caret", "pROC"))
