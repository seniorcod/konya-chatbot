"""
Konya Chatbot - Yapılandırma
Tüm ayarlar burada. Ortam değişkeni varsa onu, yoksa varsayılanı kullanır.
"""
import os


class Ayarlar:
    # --- Veritabanı ---
    DB_HOST = os.getenv("KONYA_DB_HOST", "127.0.0.1")
    DB_PORT = int(os.getenv("KONYA_DB_PORT", "3306"))
    DB_USER = os.getenv("KONYA_DB_USER", "konya_user")
    DB_PASSWORD = os.getenv("KONYA_DB_PASSWORD", "konya123")
    DB_NAME = os.getenv("KONYA_DB_NAME", "konya_db")

    # --- LLM sağlayıcı seçimi ---
    # "groq"    -> dış sunucu (varsayılan, ücretsiz API, hızlı)
    # "ollama"  -> yerel model (offline yedek)
    # "openai"  -> OpenAI API
    # "anthropic" -> Anthropic API
    LLM_SAGLAYICI = os.getenv("KONYA_LLM", "groq")

    # Groq ayarları — API anahtarı yalnızca GROQ_API_KEY ortam değişkeninden okunur
    GROQ_API_KEY = os.getenv("GROQ_API_KEY", "")
    GROQ_MODEL = os.getenv("GROQ_MODEL", "openai/gpt-oss-120b")

    # Ollama ayarları (yerel yedek)
    OLLAMA_URL = os.getenv("OLLAMA_URL", "http://localhost:11434")
    OLLAMA_MODEL = os.getenv("OLLAMA_MODEL", "qwen2.5-coder:14b")

    # OpenAI ayarları
    OPENAI_API_KEY = os.getenv("OPENAI_API_KEY", "")
    OPENAI_MODEL = os.getenv("OPENAI_MODEL", "gpt-4o-mini")

    # Anthropic ayarları
    ANTHROPIC_API_KEY = os.getenv("ANTHROPIC_API_KEY", "")
    ANTHROPIC_MODEL = os.getenv("ANTHROPIC_MODEL", "claude-3-5-sonnet-20241022")

    # --- Güvenlik ---
    IZINLI_SORGU_BASI = ("select", "with")
    YASAKLI_KELIMELER = (
        "insert", "update", "delete", "drop", "alter", "create",
        "truncate", "replace", "grant", "revoke", "into outfile",
        "load_file", "sleep(", "benchmark(", ";--",
    )
    AZAMI_SATIR = 200


ayarlar = Ayarlar()
