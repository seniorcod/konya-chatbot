"""
FastAPI sunucusu.
- POST /api/sor      : soru al, cevap dön
- GET  /api/durum    : DB ve LLM bağlantısını kontrol et
- GET  /api/ornekler : örnek soru önerileri
Statik frontend'i de servis eder (tek sunucu, tek port).
"""
import os
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles
from fastapi.responses import FileResponse
from pydantic import BaseModel

from config import ayarlar
from llm import kullanim_sayaci
from chatbot import cevapla
from database import baglanti

app = FastAPI(title="Konya Chatbot")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)


class SoruIstegi(BaseModel):
    soru: str


@app.post("/api/sor")
def sor(istek: SoruIstegi):
    soru = (istek.soru or "").strip()
    if not soru:
        return {"cevap": "Lütfen bir soru yazın.", "sql": None, "satirlar": None, "hata": None}
    return cevapla(soru)


@app.get("/api/durum")
def durum():
    db_ok, db_mesaj = False, ""
    try:
        conn = baglanti()
        with conn.cursor() as cur:
            cur.execute("SELECT COUNT(*) AS n FROM ilce")
            n = cur.fetchone()["n"]
        conn.close()
        db_ok, db_mesaj = True, f"{n} ilçe yüklü"
    except Exception as e:
        db_mesaj = str(e)
    return {
        "veritabani": {"baglandi": db_ok, "mesaj": db_mesaj},
        "llm": {"saglayici": ayarlar.LLM_SAGLAYICI, "model": _aktif_model()},
        "kullanim": kullanim_sayaci,
    }


def _aktif_model():
    s = ayarlar.LLM_SAGLAYICI
    return {
        "groq": ayarlar.GROQ_MODEL,
        "ollama": ayarlar.OLLAMA_MODEL,
        "openai": ayarlar.OPENAI_MODEL,
        "anthropic": ayarlar.ANTHROPIC_MODEL,
    }.get(s, "?")


@app.get("/api/ornekler")
def ornekler():
    return {
        "ornekler": [
            "Konya'nın en kalabalık 5 ilçesi hangileri?",
            "Etli ekmek nedir, içinde ne var?",
            "Beyşehir'de gezilecek tarihi yerler neler?",
            "Coğrafi işaretli Konya yemekleri hangileri?",
            "Mevlana kimdir?",
            "Konya'da hangi festivaller düzenlenir?",
            "İçinde bulgur olan yemekler neler?",
            "Sille nedir?",
            "Konya'nın en yüksek rakımlı ilçesi hangisi?",
            "Vejetaryenlere uygun Konya yemekleri var mı?",
        ]
    }

# --- Frontend servis (index.html + logo.png + tum statik dosyalar) ---
# frontend klasorunun tamamini kok dizinde servis eder.
# html=True sayesinde "/" istegi otomatik index.html doner.
_frontend = os.path.join(os.path.dirname(__file__), "..", "frontend")
if os.path.isdir(_frontend):
    app.mount("/", StaticFiles(directory=_frontend, html=True), name="frontend")
