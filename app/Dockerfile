# Dockerfile for Python Backend
# Multi-stage build: build dependencies, then run with gunicorn

FROM python:3.11-slim AS builder

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy and install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir --user -r requirements.txt

# Runtime stage
FROM python:3.11-slim

WORKDIR /app

# Copy installed packages from builder
COPY --from=builder /root/.local /root/.local

# Copy application code
COPY main.py .

# Make sure scripts in .local are usable
ENV PATH=/root/.local/bin:$PATH

# Environment variables (overridable at runtime)
ENV APP_NAME=ci-cd-demo-backend
ENV APP_VERSION=1.0.0
ENV ENVIRONMENT=dev
ENV PORT=5000
ENV FLASK_DEBUG=false

# Expose the application port
EXPOSE 5000

# Run with gunicorn (production WSGI server)
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "--workers", "2", "main:app"]
