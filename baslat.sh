#!/usr/bin/env bash
# Konya Chatbot - tek komutla başlat (macOS / Linux)
set -e
cd "$(dirname "$0")/backend"

echo "→ Python paketleri kuruluyor…"
pip install -r requirements.txt --quiet

echo "→ Sunucu başlıyor: http://localhost:8000"
echo "  (Durdurmak için Ctrl+C)"
python3 -m uvicorn server:app --host 0.0.0.0 --port 8000
