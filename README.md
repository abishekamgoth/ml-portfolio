# 🤖 ML & AI Portfolio — Amgoth Abhishek

[![Python](https://img.shields.io/badge/Python-3.8%2B-blue?logo=python)](https://www.python.org/)
[![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-orange?logo=jupyter)](https://jupyter.org/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-ML-green?logo=scikit-learn)](https://scikit-learn.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

> A collection of end-to-end Machine Learning and Data Science projects covering Exploratory Data Analysis, NLP-based classification, and clinical predictive modelling.

---

## 📂 Projects

| # | Project | Domain | Techniques | Notebook |
|---|---------|--------|------------|----------|
| 1 | [Credit Card EDA](#1-credit-card-eda) | Finance / Risk | EDA, Data Cleaning, Visualization | [📓 Open](credit-eda/Credit_EDA.ipynb) |
| 2 | [Hate Speech Detection](#2-hate-speech-detection--clinical-analytics) | NLP / Social Media | NLP, TF-IDF, Decision Tree | [📓 Open](hate-speech-detection/Hate_Speech_Detection.ipynb) |
| 3 | [Heart Failure Prediction](#3-heart-failure-prediction) | Healthcare / Clinical | SVM, ANN (Keras), EDA | [📓 Open](heart-failure-prediction/Heart_Failure_Prediction.ipynb) |

---

## 1. Credit Card EDA

**📁 Folder:** [`credit-eda/`](credit-eda/)

### Overview
Performs comprehensive Exploratory Data Analysis on a credit card application dataset to uncover patterns that influence loan default risk.

### Key Steps
- Data ingestion and shape inspection
- Missing value analysis — dropped columns with >47% nulls
- Categorical imputation (`OCCUPATION_TYPE` → "Others")
- Numerical imputation and outlier detection using box plots
- Univariate and bivariate visualizations with Seaborn/Matplotlib

### Tech Stack
`Python` · `Pandas` · `NumPy` · `Matplotlib` · `Seaborn`

### How to Run
```bash
cd credit-eda
jupyter notebook Credit_EDA.ipynb
```
> **Dataset required:** `application_data.csv` — place it in the `credit-eda/` folder before running.

---

## 2. Hate Speech Detection & Clinical Analytics

**📁 Folder:** [`hate-speech-detection/`](hate-speech-detection/)

### Overview
An NLP pipeline that classifies tweets into three categories — **Hate Speech**, **Offensive Language**, and **Neither** — using text preprocessing and a Decision Tree classifier.

### Key Steps
- Dataset loading from `tweet.csv`
- Text cleaning: lowercasing, URL removal, punctuation stripping, stopword removal, stemming (SnowballStemmer)
- Feature extraction using `CountVectorizer` (Bag of Words)
- Train/test split (67/33)
- Decision Tree Classifier training and evaluation
- Confusion matrix heatmap and classification report
- Live sample prediction demo

### Tech Stack
`Python` · `Pandas` · `NumPy` · `NLTK` · `scikit-learn` · `Seaborn` · `Matplotlib`

### How to Run
```bash
cd hate-speech-detection
jupyter notebook Hate_Speech_Detection.ipynb
```
> **Dataset required:** `tweet.csv` — place it in the `hate-speech-detection/` folder before running.

---

## 3. Heart Failure Prediction

**📁 Folder:** [`heart-failure-prediction/`](heart-failure-prediction/)

### Overview
Predicts patient mortality from heart failure clinical records using classical ML (SVM) and a deep learning ANN built with Keras/TensorFlow.

### Key Steps
- EDA: count plots, correlation heatmap, swarm + boxen plots per feature
- Data preprocessing: StandardScaler normalization
- Train/test split (70/30)
- **Model 1 — SVM:** trained on scaled features
- **Model 2 — ANN:** 5-layer Sequential network with Dropout, EarlyStopping, Adam optimizer
- Loss/accuracy curves, confusion matrix, classification report for both models

### Tech Stack
`Python` · `Pandas` · `NumPy` · `scikit-learn` · `TensorFlow / Keras` · `Seaborn` · `Matplotlib`

### How to Run
```bash
cd heart-failure-prediction
jupyter notebook Heart_Failure_Prediction.ipynb
```
> **Dataset required:** `heart_failure_clinical_records_dataset.csv` — place it in the `heart-failure-prediction/` folder before running.

---

## 🚀 Quick Start (All Projects)

### Option A — Local Setup
```bash
# 1. Clone the repo
git clone https://github.com/abishekamgoth/ml-portfolio.git
cd ml-portfolio

# 2. Create and activate virtual environment
python -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\activate

# 3. Install dependencies
pip install -r requirements.txt

# 4. Launch Jupyter
jupyter notebook
```

### Option B — Docker
```bash
docker build -t ml-portfolio .
docker run -p 8888:8888 -v $(pwd):/workspace ml-portfolio
# Then open the URL printed in your terminal
```

---

## 🛠️ Requirements

See [`requirements.txt`](requirements.txt) for the full list.  
Core packages: `pandas`, `numpy`, `matplotlib`, `seaborn`, `scikit-learn`, `nltk`, `tensorflow`, `jupyter`.

---

## 👤 Author

**Amgoth Abhishek**  
B.Tech — Artificial Intelligence & Data Science, IIIT Sri City (2023–2027)  

[![LinkedIn](https://img.shields.io/badge/LinkedIn-abhishek--amgoth-blue?logo=linkedin)](https://linkedin.com/in/abhishek-amgoth)
[![GitHub](https://img.shields.io/badge/GitHub-abishekamgoth-black?logo=github)](https://github.com/abishekamgoth)
[![Email](https://img.shields.io/badge/Email-abhishek.am23%40iiits.in-red?logo=gmail)](mailto:abhishek.am23@iiits.in)

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).
