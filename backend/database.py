"""
Veritabanı katmanı.
- Bağlantı havuzu yerine istek başına bağlantı (basit ve yeterli).
- Şemayı çalışma anında veritabanından okur; böylece tablo eklenince
  chatbot otomatik öğrenir, kodu elle güncellemeye gerek kalmaz.
- Sorgu güvenlik filtresi burada.
"""
import re
import pymysql
from config import ayarlar


def baglanti():
    """Salt okunur kullanıcıyla yeni bir bağlantı açar."""
    return pymysql.connect(
        host=ayarlar.DB_HOST,
        port=ayarlar.DB_PORT,
        user=ayarlar.DB_USER,
        password=ayarlar.DB_PASSWORD,
        database=ayarlar.DB_NAME,
        charset="utf8mb4",
        cursorclass=pymysql.cursors.DictCursor,
        connect_timeout=5,
    )


# Şema metnini bir kez üretip bellekte tutarız (her istekte yeniden okumak gereksiz).
_sema_onbellek = None


def sema_metni() -> str:
    """
    Veritabanının şemasını LLM'e verilecek okunabilir metne çevirir.
    Tablolar, kolonlar, tipleri, açıklamaları ve view'lar dahil.
    """
    global _sema_onbellek
    if _sema_onbellek is not None:
        return _sema_onbellek

    conn = baglanti()
    satirlar = []
    try:
        with conn.cursor() as cur:
            # Tablolar ve açıklamaları
            cur.execute("""
                SELECT TABLE_NAME, TABLE_COMMENT, TABLE_TYPE
                FROM information_schema.TABLES
                WHERE TABLE_SCHEMA = %s
                ORDER BY TABLE_TYPE, TABLE_NAME
            """, (ayarlar.DB_NAME,))
            tablolar = cur.fetchall()

            for t in tablolar:
                tip = "VIEW" if t["TABLE_TYPE"] == "VIEW" else "TABLO"
                baslik = f"\n[{tip}] {t['TABLE_NAME']}"
                if t["TABLE_COMMENT"]:
                    baslik += f"  -- {t['TABLE_COMMENT']}"
                satirlar.append(baslik)

                cur.execute("""
                    SELECT COLUMN_NAME, COLUMN_TYPE, COLUMN_COMMENT, COLUMN_KEY
                    FROM information_schema.COLUMNS
                    WHERE TABLE_SCHEMA = %s AND TABLE_NAME = %s
                    ORDER BY ORDINAL_POSITION
                """, (ayarlar.DB_NAME, t["TABLE_NAME"]))
                for c in cur.fetchall():
                    parca = f"    {c['COLUMN_NAME']} {c['COLUMN_TYPE']}"
                    if c["COLUMN_KEY"] == "PRI":
                        parca += " [PK]"
                    elif c["COLUMN_KEY"] == "MUL":
                        parca += " [FK]"
                    if c["COLUMN_COMMENT"]:
                        parca += f"  -- {c['COLUMN_COMMENT']}"
                    satirlar.append(parca)

            # Foreign key ilişkileri (JOIN'leri doğru kurabilmesi için)
            cur.execute("""
                SELECT TABLE_NAME, COLUMN_NAME, REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
                FROM information_schema.KEY_COLUMN_USAGE
                WHERE TABLE_SCHEMA = %s AND REFERENCED_TABLE_NAME IS NOT NULL
                ORDER BY TABLE_NAME
            """, (ayarlar.DB_NAME,))
            iliskiler = cur.fetchall()
            if iliskiler:
                satirlar.append("\n[İLİŞKİLER]")
                for i in iliskiler:
                    satirlar.append(
                        f"    {i['TABLE_NAME']}.{i['COLUMN_NAME']} -> "
                        f"{i['REFERENCED_TABLE_NAME']}.{i['REFERENCED_COLUMN_NAME']}"
                    )
    finally:
        conn.close()

    _sema_onbellek = "\n".join(satirlar)
    return _sema_onbellek


class GuvenlikHatasi(Exception):
    """SQL güvenlik filtresine takılan sorgular için."""
    pass


def sorgu_guvenli_mi(sql: str) -> None:
    """
    LLM'in ürettiği SQL'i çalıştırmadan önce denetler.
    Güvenli değilse GuvenlikHatasi fırlatır. Sessizce reddetmez —
    kullanıcı neden reddedildiğini görebilmeli.
    """
    temiz = sql.strip().lower()
    # Yorum satırlarını ayıkla
    temiz_kontrol = re.sub(r"/\*.*?\*/", "", temiz, flags=re.DOTALL)
    temiz_kontrol = re.sub(r"--[^\n]*", "", temiz_kontrol)
    temiz_kontrol = temiz_kontrol.strip()

    if not temiz_kontrol.startswith(ayarlar.IZINLI_SORGU_BASI):
        raise GuvenlikHatasi(
            "Yalnızca veri okuma (SELECT) sorgularına izin veriliyor."
        )

    for yasak in ayarlar.YASAKLI_KELIMELER:
        if yasak in temiz_kontrol:
            raise GuvenlikHatasi(
                f"Sorgu izin verilmeyen bir ifade içeriyor: '{yasak.strip()}'"
            )

    # Birden fazla ifade (statement) engellenir — tek SELECT çalışır.
    # Sondaki noktalı virgülü saymayız.
    govde = temiz_kontrol.rstrip(";")
    if ";" in govde:
        raise GuvenlikHatasi("Aynı anda birden fazla sorgu çalıştırılamaz.")


def sorgu_calistir(sql: str):
    """
    Güvenlik denetiminden geçen SELECT'i çalıştırır, satırları döndürür.
    Otomatik LIMIT ekler (LLM unutmuşsa sonucu sınırlar).
    """
    sorgu_guvenli_mi(sql)

    calistirilacak = sql.strip().rstrip(";")
    # Zaten LIMIT yoksa güvenlik için ekle
    if not re.search(r"\blimit\b", calistirilacak, re.IGNORECASE):
        calistirilacak += f" LIMIT {ayarlar.AZAMI_SATIR}"

    conn = baglanti()
    try:
        with conn.cursor() as cur:
            cur.execute(calistirilacak)
            return cur.fetchall()
    finally:
        conn.close()
