# 💳 Credit Card EDA — Risk Analysis

[![Python](https://img.shields.io/badge/Python-3.8%2B-blue)](https://www.python.org/)
[![Pandas](https://img.shields.io/badge/Pandas-EDA-green)](https://pandas.pydata.org/)

## 📌 Overview
Exploratory Data Analysis on a real-world credit card application dataset. The goal is to understand borrower behaviour, identify patterns that indicate loan default risk, and prepare the data for downstream ML modelling.

## 📂 Files
| File | Description |
|------|-------------|
| `Credit_EDA.ipynb` | Main analysis notebook |
| `application_data.csv` | *(Not included — see below)* Primary dataset |

> **Dataset:** Place `application_data.csv` in this folder before running the notebook. The dataset contains applicant demographics, financial history, and loan repayment status.

## 🔍 Analysis Highlights

- **Data Inspection** — shape, dtypes, null counts
- **Missing Value Treatment** — dropped columns with >47% nulls; imputed categorical (`OCCUPATION_TYPE` → "Others") and numerical columns
- **Outlier Detection** — box plots on `EXT_SOURCE_3` and other numeric features
- **Univariate Analysis** — distribution plots for key variables
- **Bivariate Analysis** — relationship between features and default target

## 🛠️ Tech Stack
| Library | Purpose |
|---------|---------|
| `pandas` | Data loading, cleaning, manipulation |
| `numpy` | Numerical operations |
| `matplotlib` | Base plotting |
| `seaborn` | Statistical visualizations |

## ▶️ How to Run
```bash
# From repo root
cd credit-eda
pip install -r ../requirements.txt
jupyter notebook Credit_EDA.ipynb
```

## 📊 Key Findings
- A significant portion of columns had >47% missing values and were dropped to avoid misleading insights.
- `OCCUPATION_TYPE` had ~31% missing values, imputed as "Others" to preserve sample size.
- `EXT_SOURCE_3` showed no extreme skew but had notable missing data requiring median imputation.

---
[← Back to Portfolio](../README.md)
