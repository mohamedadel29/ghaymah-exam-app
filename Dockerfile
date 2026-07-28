# ---- Base image ----
FROM python:3.12-slim

# ---- Metadata ----
LABEL maintainer="Mohamed Adel"
LABEL description="Simple Flask API with /health endpoint, deployed on Ghaymah Containers"

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .


RUN useradd -m appuser
USER appuser

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8080/health')" || exit 1

CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "2", "app:app"]
