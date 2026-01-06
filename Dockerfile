FROM python:3.11-slim

# Install system dependencies for Scanpy
RUN apt-get update && apt-get install -y \
    build-essential \
    libhdf5-dev \
    gcc \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8080

# CRITICAL: Use python directly
CMD ["python", "main.py"]