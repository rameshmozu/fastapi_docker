FROM python:3.11-slim

WORKDIR /app

# Install dependencies
COPY app/requirements.txt .
RUN pip install --no-cache-dir --timeout=100 -r requirements.txt

# Copy source code
COPY ./app /app

# Expose FastAPI port
EXPOSE 8000

# Run FastAPI with auto-reload
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]
