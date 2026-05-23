# ─────────────────────────────────────────────
# ML Portfolio — Amgoth Abhishek
# Runs all three Jupyter notebooks in one image
# ─────────────────────────────────────────────
FROM python:3.10-slim

LABEL maintainer="abhishek.am23@iiits.in"
LABEL description="ML Portfolio: Credit EDA | Hate Speech Detection | Heart Failure Prediction"

# Set working directory
WORKDIR /workspace

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy and install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

# Download NLTK data (required for hate speech notebook)
RUN python -c "import nltk; nltk.download('stopwords'); nltk.download('punkt')"

# Copy all project files
COPY . .

# Expose Jupyter port
EXPOSE 8888

# Start Jupyter Notebook (no token for ease of local use)
CMD ["jupyter", "notebook", \
     "--ip=0.0.0.0", \
     "--port=8888", \
     "--no-browser", \
     "--allow-root", \
     "--NotebookApp.token=''", \
     "--NotebookApp.password=''", \
     "--notebook-dir=/workspace"]
