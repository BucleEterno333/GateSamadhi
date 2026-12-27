FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl ca-certificates && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY backend.py .

ENV PORT=8000
ENV REQUIRE_AUTH=1
ENV MAX_CONCURRENT=4

EXPOSE 8000

CMD ["python", "backend.py"]