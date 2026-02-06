FROM python:3.13-slim

WORKDIR /code

# Install dependencies first for better caching
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the script
COPY ingest_data.py .

ENTRYPOINT ["python", "ingest_data.py"]
