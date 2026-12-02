#!/usr/bin/env bash
# Docker olmadan geliştirme: backend ve frontend'i ayrı terminallerde başlatır (macOS/Linux)
set -e
KOK="$(cd "$(dirname "$0")/../.." && pwd)"
echo "İlk kez:     cd $KOK/sehir-simulator-backend && pip install -r requirements.txt && python veri_indir.py && python veri_indir.py --bina"
echo "             cd $KOK/sehir-simulator-frontend && npm install"
echo "1. terminal:  cd $KOK/sehir-simulator-backend && uvicorn api.main:app --host 127.0.0.1 --port 8000"
echo "2. terminal:  cd $KOK/sehir-simulator-frontend && npm run dev"
echo "Uygulama: http://127.0.0.1:5173 · Swagger: http://127.0.0.1:8000/docs"
