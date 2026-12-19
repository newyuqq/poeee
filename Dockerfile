FROM python:3.11-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends git libcairo2 && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .

EXPOSE 8080
CMD ["python3", "-m", "hikka", "--root", "--port", "8080"]
