"""
LLM sağlayıcı katmanı.
Tek bir `llm_sor()` fonksiyonu; arkada Groq / Ollama / OpenAI / Anthropic'ten
hangisi seçiliyse ona gider. Sağlayıcı değiştirmek için config'te tek satır yeter.
"""
import httpx
from config import ayarlar

# --- Basit kullanım sayacı (oturum boyunca) ---
# Groq token limitini değil istek limitini kullanır ama ikisini de takip ederiz.
kullanim_sayaci = {
    "istek": 0,           # toplam soru sayısı (bu oturum)
    "giris_token": 0,     # prompt token
    "cikis_token": 0,     # completion token
    "toplam_token": 0,
}

def _token_ekle(usage: dict):
    """Groq/OpenAI yanıtındaki usage alanını sayaca işler."""
    if not usage:
        return
    g = usage.get("prompt_tokens", 0) or 0
    c = usage.get("completion_tokens", 0) or 0
    kullanim_sayaci["istek"] += 1
    kullanim_sayaci["giris_token"] += g
    kullanim_sayaci["cikis_token"] += c
    kullanim_sayaci["toplam_token"] += (g + c)


class LLMHatasi(Exception):
    pass


def _groq(sistem: str, kullanici: str) -> str:
    """Groq — OpenAI uyumlu endpoint. Dış sunucuda çalışır, hızlıdır."""
    if not ayarlar.GROQ_API_KEY or ayarlar.GROQ_API_KEY.startswith("BURAYA"):
        raise LLMHatasi(
            "Groq API anahtarı tanımlı değil. "
            "GROQ_API_KEY ortam değişkenini tanımlayın. "
            "Anahtarı console.groq.com'dan ücretsiz alabilirsiniz."
        )
    url = "https://api.groq.com/openai/v1/chat/completions"
    basliklar = {"Authorization": f"Bearer {ayarlar.GROQ_API_KEY}"}
    govde = {
        "model": ayarlar.GROQ_MODEL,
        "messages": [
            {"role": "system", "content": sistem},
            {"role": "user", "content": kullanici},
        ],
        "temperature": 0,
    }
    try:
        with httpx.Client(timeout=60) as c:
            y = c.post(url, json=govde, headers=basliklar)
            y.raise_for_status()
            veri = y.json()
            _token_ekle(veri.get("usage"))
            return veri["choices"][0]["message"]["content"]
    except httpx.HTTPStatusError as e:
        if e.response.status_code == 401:
            raise LLMHatasi("Groq API anahtarı geçersiz. GROQ_API_KEY değerini kontrol edin.")
        if e.response.status_code == 429:
            raise LLMHatasi("Groq hız sınırına ulaşıldı. Birkaç saniye sonra tekrar deneyin.")
        raise LLMHatasi(f"Groq hatası: {e.response.status_code}")
    except httpx.ConnectError:
        raise LLMHatasi("Groq'a bağlanılamadı. İnternet bağlantınızı kontrol edin.")


def _ollama(sistem: str, kullanici: str) -> str:
    """Ollama — yerel model (offline yedek)."""
    url = f"{ayarlar.OLLAMA_URL}/api/chat"
    govde = {
        "model": ayarlar.OLLAMA_MODEL,
        "messages": [
            {"role": "system", "content": sistem},
            {"role": "user", "content": kullanici},
        ],
        "stream": False,
        "options": {"temperature": 0},
    }
    try:
        with httpx.Client(timeout=120) as c:
            y = c.post(url, json=govde)
            y.raise_for_status()
            return y.json()["message"]["content"]
    except httpx.ConnectError:
        raise LLMHatasi(
            "Ollama'ya bağlanılamadı. 'ollama serve' çalışıyor mu? "
            f"Model indirildi mi? ('ollama pull {ayarlar.OLLAMA_MODEL}')"
        )


def _openai(sistem: str, kullanici: str) -> str:
    if not ayarlar.OPENAI_API_KEY:
        raise LLMHatasi("OPENAI_API_KEY tanımlı değil.")
    url = "https://api.openai.com/v1/chat/completions"
    basliklar = {"Authorization": f"Bearer {ayarlar.OPENAI_API_KEY}"}
    govde = {
        "model": ayarlar.OPENAI_MODEL,
        "messages": [
            {"role": "system", "content": sistem},
            {"role": "user", "content": kullanici},
        ],
        "temperature": 0,
    }
    with httpx.Client(timeout=120) as c:
        y = c.post(url, json=govde, headers=basliklar)
        y.raise_for_status()
        return y.json()["choices"][0]["message"]["content"]


def _anthropic(sistem: str, kullanici: str) -> str:
    if not ayarlar.ANTHROPIC_API_KEY:
        raise LLMHatasi("ANTHROPIC_API_KEY tanımlı değil.")
    url = "https://api.anthropic.com/v1/messages"
    basliklar = {
        "x-api-key": ayarlar.ANTHROPIC_API_KEY,
        "anthropic-version": "2023-06-01",
    }
    govde = {
        "model": ayarlar.ANTHROPIC_MODEL,
        "max_tokens": 1024,
        "system": sistem,
        "messages": [{"role": "user", "content": kullanici}],
    }
    with httpx.Client(timeout=120) as c:
        y = c.post(url, json=govde, headers=basliklar)
        y.raise_for_status()
        return y.json()["content"][0]["text"]


def llm_sor(sistem: str, kullanici: str) -> str:
    """Seçili sağlayıcıya sorar, düz metin döndürür."""
    s = ayarlar.LLM_SAGLAYICI
    if s == "groq":
        return _groq(sistem, kullanici)
    if s == "ollama":
        return _ollama(sistem, kullanici)
    if s == "openai":
        return _openai(sistem, kullanici)
    if s == "anthropic":
        return _anthropic(sistem, kullanici)
    raise LLMHatasi(f"Bilinmeyen LLM sağlayıcı: {s}")
