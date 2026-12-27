@echo off
REM Konya Chatbot - tek komutla baslat (Windows)
cd /d "%~dp0backend"

echo → Python paketleri kuruluyor...
pip install -r requirements.txt --quiet

echo → Sunucu basliyor: http://localhost:8000
echo   (Durdurmak icin Ctrl+C)
python -m uvicorn server:app --host 0.0.0.0 --port 8000
