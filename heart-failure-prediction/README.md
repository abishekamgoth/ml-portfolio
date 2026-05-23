# ❤️ Predicting Mortality of Heart Failure Patients

[![Python](https://img.shields.io/badge/Python-3.8%2B-blue)](https://www.python.org/)
[![TensorFlow](https://img.shields.io/badge/TensorFlow-2.x-orange?logo=tensorflow)](https://www.tensorflow.org/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-SVM-green)](https://scikit-learn.org/)

## 📌 Overview
A clinical machine learning project that predicts the likelihood of death in heart failure patients using their medical records. Two models are implemented and compared: a classical **SVM** and a deep learning **Artificial Neural Network (ANN)**.

## 📂 Files
| File | Description |
|------|-------------|
| `Heart_Failure_Prediction.ipynb` | Full EDA + modelling notebook |
| `heart_failure_clinical_records_dataset.csv` | *(Not included — see below)* |

> **Dataset:** Place `heart_failure_clinical_records_dataset.csv` in this folder.  
> Available on [Kaggle](https://www.kaggle.com/datasets/andrewmvd/heart-failure-clinical-data) — 299 patients, 13 clinical attributes.

## 🔬 Clinical Features Used
| Feature | Description |
|---------|-------------|
| `age` | Age of patient |
| `creatinine_phosphokinase` | CPK enzyme level in blood |
| `ejection_fraction` | % of blood leaving heart per contraction |
| `platelets` | Platelets in blood (kiloplatelets/mL) |
| `serum_creatinine` | Creatinine in blood (mg/dL) |
| `serum_sodium` | Sodium in blood (mEq/L) |
| `time` | Follow-up period (days) |
| `DEATH_EVENT` | Target — 1 if patient died, 0 otherwise |

## 🔄 Pipeline

```
Raw Clinical Data (299 patients, 13 features)
    │
    ▼
EDA: Count plots · Correlation heatmap · Swarm + Boxen plots
    │
    ▼
Preprocessing: StandardScaler normalization
    │
    ▼
Train / Test Split (70% / 30%)
    ├──────────────────┬──────────────────────
    ▼                  ▼
  SVM             ANN (Keras Sequential)
  (sklearn)       5 layers + Dropout
                  EarlyStopping (patience=20)
                  Binary Crossentropy · Adam
    │                  │
    ▼                  ▼
Confusion Matrix · Classification Report · Accuracy
```

## 🏗️ ANN Architecture
```
Input (12 features)
  → Dense(128, relu)
  → Dense(64, relu)
  → Dense(32, relu)
  → Dropout(0.25)
  → Dense(8, relu)
  → Dropout(0.5)
  → Dense(1, sigmoid)       ← Binary output (death / survival)
```
- **Optimizer:** Adam
- **Loss:** Binary Crossentropy
- **Early Stopping:** min_delta=0.001, patience=20, restore best weights

## 🛠️ Tech Stack
| Library | Purpose |
|---------|---------|
| `pandas` / `numpy` | Data handling |
| `matplotlib` / `seaborn` | EDA visualizations |
| `scikit-learn` | Preprocessing, SVM, metrics |
| `tensorflow.keras` | ANN model building & training |

## ▶️ How to Run
```bash
# From repo root
cd heart-failure-prediction
pip install -r ../requirements.txt
jupyter notebook Heart_Failure_Prediction.ipynb
```

## 📈 Evaluation Metrics
Both models are evaluated using:
- Confusion matrix (heatmap)
- Accuracy score
- Precision, Recall, F1-score (classification report)
- Training/Validation loss and accuracy curves (ANN only)

---
[← Back to Portfolio](../README.md)
