# 🚨 Hate Speech Detection & Clinical Analytics System

[![Python](https://img.shields.io/badge/Python-3.8%2B-blue)](https://www.python.org/)
[![NLP](https://img.shields.io/badge/NLP-NLTK-yellow)](https://www.nltk.org/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-Classification-green)](https://scikit-learn.org/)

## 📌 Overview
An NLP-based text classification system that detects hate speech and offensive language in social media tweets. The model distinguishes between three classes:

| Label | Description |
|-------|-------------|
| `0` — Hate Speech | Content that promotes hatred |
| `1` — Offensive Language | Offensive but not hateful |
| `2` — Neither | Clean / neutral content |

## 📂 Files
| File | Description |
|------|-------------|
| `Hate_Speech_Detection.ipynb` | Full pipeline notebook |
| `tweet.csv` | *(Not included — see below)* Tweet dataset |

> **Dataset:** Place `tweet.csv` in this folder. The CSV must contain at minimum a `tweet` column and a `class` column (0/1/2).

## 🔄 Pipeline

```
Raw Tweets
    │
    ▼
Text Cleaning
  ├─ Lowercase
  ├─ Remove URLs, HTML tags, punctuation
  ├─ Remove digits/special chars
  ├─ Stopword removal (NLTK)
  └─ Stemming (SnowballStemmer)
    │
    ▼
Feature Extraction (CountVectorizer — Bag of Words)
    │
    ▼
Train/Test Split (67% / 33%)
    │
    ▼
Decision Tree Classifier
    │
    ▼
Evaluation: Confusion Matrix · Accuracy · Classification Report
    │
    ▼
Live Prediction Demo
```

## 🛠️ Tech Stack
| Library | Purpose |
|---------|---------|
| `pandas` | Data loading and manipulation |
| `numpy` | Array operations |
| `nltk` | Stopwords, stemming |
| `re` / `string` | Regex-based text cleaning |
| `scikit-learn` | CountVectorizer, DecisionTree, metrics |
| `seaborn` / `matplotlib` | Confusion matrix heatmap |

## ▶️ How to Run
```bash
# From repo root
cd hate-speech-detection

# Install dependencies
pip install -r ../requirements.txt

# Download NLTK data (first time only)
python -c "import nltk; nltk.download('stopwords')"

# Launch notebook
jupyter notebook Hate_Speech_Detection.ipynb
```

## 📈 Results
- **Classifier:** Decision Tree
- **Split:** 67% train / 33% test
- **Evaluation:** Confusion matrix heatmap + full classification report (precision, recall, F1)
- **Live Demo:** Predicts hate speech in a custom input sentence

## 🔮 Sample Prediction
```python
sample = "let's unite kill all the people who are protesting against the government"
# → Predicted: Hate Speech
```

---
[← Back to Portfolio](../README.md)
