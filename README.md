# Konya Rehber — Yapay Zekâ Chatbot

Konya veritabanındaki bilgileri kullanarak doğal dilde sorulan sorulara cevap veren bir chatbot. Kullanıcı Türkçe soru sorar, sistem soruyu SQL'e çevirir, veritabanında çalıştırır ve sonucu akıcı bir Türkçe cevaba dönüştürür.

Cevabın altında üretilen SQL ve dönen ham veri de gösterilir — böylece cevabın gerçekten veritabanına dayandığı doğrulanabilir.

---

## Nasıl çalışır

```
Kullanıcı sorusu
      ↓
[1] LLM soruyu SQL'e çevirir   (şema + view'lar bağlam olarak verilir)
      ↓
[2] Güvenlik filtresi          (yalnızca SELECT; DROP/DELETE reddedilir)
      ↓
[3] MySQL sorguyu çalıştırır   (salt okunur kullanıcı)
      ↓
[4] LLM sonucu Türkçe cevaba dönüştürür
      ↓
Arayüz: cevap + SQL + veri tablosu
```

İki aşamada da aynı LLM kullanılır ama farklı görevlerle: önce "SQL yazar", sonra "veriyi yorumlar".

---

## Gereksinimler

- Python 3.9+
- MySQL 8.0+
- Bir LLM sağlayıcı — dört seçenekten biri:
  - **Groq API** (varsayılan)
  - Ollama (yerel, internetsiz çalışır)
  - OpenAI API
  - Anthropic API

---

## Kurulum

### 1. Veritabanı hazır olmalı

`konya_db_full.sql` 27 tablo ve 17 view içerir. Dosya, varsa `konya_db` veritabanını **silip baştan oluşturur**:

```bash
mysql -u root -p --default-character-set=utf8mb4 < konya_db_full.sql
```

Ardından chatbot'un bağlanacağı salt okunur kullanıcıyı oluşturun:

```sql
CREATE USER 'konya_user'@'localhost' IDENTIFIED BY 'konya123';
GRANT SELECT ON konya_db.* TO 'konya_user'@'localhost';
FLUSH PRIVILEGES;
```

Şifreyi değiştirirseniz `backend/config.py` içindeki `DB_PASSWORD` değerini de güncelleyin (veya ortam değişkeni kullanın, aşağıya bakın).

### 2. LLM'i hazırlayın

**Groq (varsayılan):** [console.groq.com](https://console.groq.com) üzerinden anahtar alın ve ortam değişkeni olarak tanımlayın:

```bash
export GROQ_API_KEY=...
```

**Ollama (yerel):** `export KONYA_LLM=ollama` yazın, ardından:

Ollama kurulu değilse [ollama.com](https://ollama.com) üzerinden indirin, sonra modeli çekin:

```bash
ollama pull qwen2.5-coder:14b
```

`qwen2.5-coder` SQL üretmede iyidir. Daha küçük/hızlı bir seçenek için `qwen2.5-coder:1.5b`, daha genel sohbet için `llama3.1:8b` da kullanılabilir. Model adını `config.py`'de `OLLAMA_MODEL` ile değiştirin.

Ollama'nın çalıştığından emin olun:

```bash
ollama serve
```

(Çoğu kurulumda arka planda otomatik çalışır.)

### 3. Chatbot'u başlatın

**macOS / Linux:**
```bash
./baslat.sh
```

**Windows:**
```
baslat.bat
```

İlk çalıştırmada Python paketlerini kurar, sonra sunucuyu başlatır. Tarayıcıda açın:

```
http://localhost:8000
```

---

## LLM sağlayıcıyı değiştirmek

`backend/config.py` içinde tek satır:

```python
LLM_SAGLAYICI = os.getenv("KONYA_LLM", "groq")   # "groq" | "ollama" | "openai" | "anthropic"
```

Ortam değişkeniyle de yapılabilir (kodu değiştirmeden):

```bash
# OpenAI kullan
export KONYA_LLM=openai
export OPENAI_API_KEY=sk-...

# Anthropic kullan
export KONYA_LLM=anthropic
export ANTHROPIC_API_KEY=sk-ant-...
```

API anahtarları koda yazılmaz, yalnızca ortam değişkeninden okunur — güvenlik için önemli.

---

## Yapılandırma (ortam değişkenleri)

Hepsinin makul varsayılanı var; yalnızca değiştirmek istediğinizi tanımlayın.

| Değişken | Varsayılan | Açıklama |
|---|---|---|
| `KONYA_DB_HOST` | 127.0.0.1 | MySQL adresi |
| `KONYA_DB_PORT` | 3306 | MySQL portu |
| `KONYA_DB_USER` | konya_user | DB kullanıcısı |
| `KONYA_DB_PASSWORD` | konya123 | DB şifresi |
| `KONYA_DB_NAME` | konya_db | Veritabanı adı |
| `KONYA_LLM` | groq | LLM sağlayıcı |
| `GROQ_API_KEY` | — | Groq anahtarı |
| `GROQ_MODEL` | openai/gpt-oss-120b | Groq modeli |
| `OLLAMA_MODEL` | qwen2.5-coder:14b | Ollama modeli |
| `OPENAI_API_KEY` | — | OpenAI anahtarı |
| `ANTHROPIC_API_KEY` | — | Anthropic anahtarı |

---

## Proje yapısı

```
konya-chatbot/
├── baslat.sh / baslat.bat      Tek komutla başlatma
├── konya_db_full.sql           Veritabanı: şema, veri ve view'lar
├── backend/
│   ├── config.py               Tüm ayarlar
│   ├── database.py             DB bağlantısı, şema okuma, güvenlik filtresi
│   ├── llm.py                  LLM sağlayıcı katmanı (Groq/Ollama/OpenAI/Anthropic)
│   ├── chatbot.py              Soru→SQL→cevap boru hattı
│   ├── server.py               FastAPI sunucusu
│   └── requirements.txt
└── frontend/
    └── index.html              Tek dosyalık arayüz
```

Şema, chatbot başlarken veritabanından **otomatik** okunur (`database.py` → `sema_metni`). Yani veritabanına yeni tablo eklerseniz, chatbot'u yeniden başlatmanız yeter — kodu elle güncellemenize gerek yok.

---

## Güvenlik

LLM'in ürettiği SQL doğrudan çalıştırılmaz, önce denetlenir (`database.py` → `sorgu_guvenli_mi`):

- Yalnızca `SELECT` / `WITH` ile başlayan sorgulara izin verilir
- `INSERT`, `UPDATE`, `DELETE`, `DROP`, `ALTER`, `CREATE`, `TRUNCATE`, `GRANT` vb. reddedilir
- Aynı anda birden fazla sorgu (`;` ile ayrılmış) engellenir
- Sonuç otomatik `LIMIT` ile sınırlanır

Ek olarak veritabanına **salt okunur** kullanıcıyla bağlanılır. Yani filtre bir şekilde aşılsa bile, kullanıcının zaten yazma yetkisi yoktur. İki katmanlı koruma.

---

## Sık karşılaşılan sorunlar

**"Ollama'ya bağlanılamadı"**
`ollama serve` çalışıyor mu? Model indirildi mi? (`ollama list` ile kontrol edin.)

**"veritabanı yok" / bağlantı hatası**
MySQL çalışıyor mu? `konya_user` oluşturuldu mu, şifre `config.py` ile eşleşiyor mu?

**Türkçe karakterler bozuk**
Bağlantı zaten `utf8mb4` ile açılıyor; sorun sürerse veritabanının `utf8mb4_turkish_ci` collation ile kurulduğunu doğrulayın.

**MySQL 9.x'te kimlik doğrulama hatası**
9.x'te `mysql_native_password` kaldırıldı. PyMySQL güncel sürümü `caching_sha2_password` destekler; `pip install --upgrade pymysql` yapın.

**LLM yanlış SQL üretiyor**
Sorular çok karmaşıksa model zorlanabilir. Daha büyük bir model deneyin veya API sağlayıcıya geçin. `chatbot.py` içindeki örnek sorgulara yenilerini eklemek de doğruluğu artırır.

---

## Geliştirme fikirleri (ileride)

- Sohbet geçmişi (bağlamlı takip soruları: "peki oranın nüfusu?")
- Cevapları grafikle gösterme (nüfus karşılaştırması → bar grafik)
- Sesli soru (Web Speech API)
- Sık sorulan soruları önbelleğe alma (aynı soru → LLM'e gitmeden cevap)
