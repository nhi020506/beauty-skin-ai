# image ai-service (Python + FastAPI + YOLO)
FROM python:3.11-slim

# thu vien he thong ma OpenCV (di kem ultralytics) can
RUN apt-get update \
    && apt-get install -y --no-install-recommends libgl1 libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# TODO: torch ban mac dinh rat nang (co CUDA); can nhac cai ban CPU:
#       pip install torch --index-url https://download.pytorch.org/whl/cpu (giai doan 6)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app ./app
# model da train (best.pt) duoc gan vao luc chay qua volume ./models (xem docker-compose.yml)

EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
