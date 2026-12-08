FROM python:3.12-slim

WORKDIR /app

# Flush stdout/stderr immediately so `docker compose logs` shows output live
ENV PYTHONUNBUFFERED=1

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY app.py .

# Run the application
ENTRYPOINT ["python", "app.py"]
