# Use a Python 3.12 slim image for a smaller footprint
FROM python:3.12-slim

# 1. Install System Dependencies for Unstructured and PDF Parsing
RUN apt-get update && apt-get install -y \
    build-essential \
    libpoppler-cpp-dev \
    pkg-config \
    python3-dev \
    poppler-utils \
    tesseract-ocr \
    && rm -rf /var/lib/apt/lists/*

# 2. Set Working Directory
WORKDIR /app

# 3. Install Python Dependencies
# We copy requirements first to leverage Docker caching
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. Pre-download the PubMedBERT model
# This prevents the container from downloading the model every time it starts
RUN python -c "from sentence_transformers import SentenceTransformer; \
    SentenceTransformer('NeuML/pubmedbert-base-embeddings')"

# 5. Copy Project Files
COPY . .

# 6. Expose FastAPI Port
EXPOSE 8000

# 7. Run the Application
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]