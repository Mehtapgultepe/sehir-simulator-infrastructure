# Hugging Face Spaces için tek kapsayıcı: arayüz + API aynı adreste (port 7860).
# Kod GitHub'dan çekilir; veri dosyaları bu Space'in veri/ klasöründen kopyalanır.

# 1) Arayüzü derle
FROM node:20-alpine AS arayuz
RUN apk add --no-cache git
ARG SURUM=main
RUN git clone --depth 1 --branch ${SURUM} https://github.com/Mehtapgultepe/sehir-simulator-frontend /fe
WORKDIR /fe
RUN npm install && npm run build

# 2) Backend + derlenmiş arayüz
FROM python:3.11-slim
RUN apt-get update && apt-get install -y --no-install-recommends git && rm -rf /var/lib/apt/lists/*
RUN useradd -m -u 1000 user
WORKDIR /app
ARG SURUM=main
RUN git clone --depth 1 --branch ${SURUM} https://github.com/Mehtapgultepe/sehir-simulator-backend .
RUN pip install --no-cache-dir -r requirements.txt
COPY --chown=user veri/ ./veri/
COPY --from=arayuz --chown=user /fe/dist ./arayuz
RUN chown -R user /app
USER user
ENV ARAYUZ_KLASORU=/app/arayuz PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1
EXPOSE 7860
CMD ["uvicorn", "api.main:app", "--host", "0.0.0.0", "--port", "7860"]
