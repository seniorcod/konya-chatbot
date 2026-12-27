"""
Chatbot çekirdeği - iki aşamalı boru hattı:
  1) Soru -> SQL      (LLM, şema bağlamıyla)
  2) Sonuç -> Türkçe cevap (LLM, veriyi yorumlar)

Araya güvenlik filtresi ve hata yönetimi girer.
"""
import re
import json
from database import sema_metni, sorgu_calistir, GuvenlikHatasi
from llm import llm_sor, LLMHatasi


# ---------------------------------------------------------------------
# Aşama 1: Soru -> SQL
# ---------------------------------------------------------------------

# Few-shot örnekler: modele "senden beklenen çıktı tam olarak budur" der.
# Sadece ham SQL, açıklama yok — model bu kalıbı taklit eder.
_ORNEKLER = """ÖRNEKLER (girdi -> beklenen çıktı):

Soru: Konya'nın en kalabalık 5 ilçesi
SELECT ilce_adi, nufus FROM v_ilce_ozet ORDER BY nufus DESC LIMIT 5

Soru: Konya'nın en meşhur yemekleri neler?
SELECT yemek_adi, kategori, kaynak_ilce FROM v_yemek_detay ORDER BY populerlik_puani DESC LIMIT 15

Soru: Etli ekmek nedir?
SELECT yemek_adi, kategori, malzemeler, aciklama FROM v_yemek_detay WHERE yemek_adi LIKE '%tli ekmek%'

Soru: Beyşehir'de gezilecek yerler
SELECT yer_adi, yer_turu, yapim_yili_metin FROM v_turistik_yer_detay WHERE ilce_adi = 'Beyşehir'

Soru: Sille nedir?
SELECT varlik_turu, ad, alt_tur, ilce_adi FROM v_genel_arama WHERE ad LIKE '%Sille%'

Soru: İçinde bulgur olan yemekler
SELECT DISTINCT yemek_adi FROM v_yemek_malzeme_liste WHERE malzeme_adi LIKE '%ulgur%'

Soru: Coğrafi işaretli Konya yemekleri
SELECT yemek_adi, kaynak_ilce FROM v_yemek_detay WHERE cografi_isaret = TRUE

Soru: Konya'da hangi yemekler meşhur? (DİKKAT: "Konya" ilin adıdır, ilçe değil. Ilçe filtresi EKLEME.)
SELECT yemek_adi, kategori, kaynak_ilce FROM v_yemek_detay LIMIT 20

Soru: Mevlana kimdir?
SELECT sahsiyet_adi, alan, aciklama FROM v_sahsiyet_detay WHERE sahsiyet_adi LIKE '%Mevl%' LIMIT 1

--- Aynı soru farklı/bozuk ifadelerle de gelebilir. Hepsini doğru anla: ---

Soru: konyanin en kalabalik illeri top 5
SELECT ilce_adi, nufus FROM v_ilce_ozet ORDER BY nufus DESC LIMIT 5

Soru: en kalabalik ilceler hangileri
SELECT ilce_adi, nufus FROM v_ilce_ozet ORDER BY nufus DESC LIMIT 10

Soru: nufusu en fazla olan yerler
SELECT ilce_adi, nufus FROM v_ilce_ozet ORDER BY nufus DESC LIMIT 10

Soru: konyada nerde ne yenir meshur
SELECT yemek_adi, kategori, kaynak_ilce FROM v_yemek_detay LIMIT 20

Soru: etli ekmek ne ki
SELECT yemek_adi, kategori, malzemeler, aciklama FROM v_yemek_detay WHERE yemek_adi LIKE '%tli ekmek%'

Soru: beysehirde gezcek yerler nelerdir
SELECT yer_adi, yer_turu, yapim_yili_metin FROM v_turistik_yer_detay WHERE ilce_adi = 'Beyşehir'

Soru: tarihi yapilar goster bana
SELECT yer_adi, yer_turu, ilce_adi, yapim_yili_metin FROM v_turistik_yer_detay LIMIT 20

Soru: konyada kac ilce var
SELECT COUNT(*) AS ilce_sayisi FROM v_ilce_ozet

Soru: en yuksek rakimli ilce
SELECT ilce_adi, rakim_m FROM v_ilce_ozet ORDER BY rakim_m DESC LIMIT 5

Soru: mevlananin eserleri
SELECT sahsiyet_adi, eserleri FROM v_sahsiyet_detay WHERE sahsiyet_adi LIKE '%Mevl%' LIMIT 1

Soru: vejeteryan yemek var mi
SELECT yemek_adi, kategori FROM v_yemek_detay WHERE vejetaryen = TRUE LIMIT 20

Soru: en meşhur yemek nedir? / konyanın en meşhur 3 yemeği
SELECT yemek_adi, kategori, populerlik FROM v_yemek_detay ORDER BY populerlik DESC LIMIT 3

Soru: en iyi / en güzel / en meşhur lokantalar nerede?
SELECT restoran_adi, ilce_adi, meshur_yemek, mutfak_turu FROM v_restoran_detay ORDER BY puan DESC LIMIT 10

Soru: etli ekmek nerede yenir? / etli ekmeğin meşhur olduğu lokanta
SELECT restoran_adi, ilce_adi, meshur_yemek FROM v_restoran_detay WHERE meshur_yemek LIKE '%tli ekmek%' OR meshur_yemek LIKE '%tli Ekmek%'

Soru: Beyşehir'de nerede yemek yenir?
SELECT restoran_adi, mutfak_turu, meshur_yemek FROM v_restoran_detay WHERE ilce_adi = 'Beyşehir'"""


def _view_listesi() -> str:
    """View adlarini ve kolonlarini DB'den cekip net liste yapar.
    Modelin view adi uydurmasini (v_ilce_ozet -> G_ozet gibi) engeller."""
    from database import baglanti
    from config import ayarlar
    conn = baglanti()
    satirlar = []
    try:
        with conn.cursor() as cur:
            cur.execute("""
                SELECT TABLE_NAME,
                       GROUP_CONCAT(COLUMN_NAME ORDER BY ORDINAL_POSITION SEPARATOR ', ') AS kolonlar
                FROM information_schema.COLUMNS
                WHERE TABLE_SCHEMA = %s AND TABLE_NAME LIKE 'v\\_%%'
                GROUP BY TABLE_NAME ORDER BY TABLE_NAME
            """, (ayarlar.DB_NAME,))
            for r in cur.fetchall():
                satirlar.append(f"  {r['TABLE_NAME']}({r['kolonlar']})")
    finally:
        conn.close()
    return "\n".join(satirlar)


def _sql_sistem_promptu() -> str:
    return f"""Görevin: Kullanıcının Türkçe sorusunu, aşağıdaki şemaya uygun TEK bir MySQL SELECT sorgusuna çevirmek.

ÇOK ÖNEMLİ:
- Sen bir metin-to-SQL çeviricisisin. ASLA soruyu kendin cevaplama, ASLA açıklama yazma.
- Çıktın SADECE ve SADECE bir SQL sorgusu olmalı. Başka hiçbir şey yazma.
- Cevabın "SELECT" veya "WITH" kelimesiyle başlamalı.
- Markdown, ``` işareti, "İşte sorgu:" gibi girişler YASAK.

TABLO/VIEW ADI KURALI (EN ÖNEMLİSİ):
- Aşağıdaki listede yazan view adlarını HARFİ HARFİNE, AYNEN kullan.
- View adını ASLA kısaltma, değiştirme, çevirme. "v_ilce_ozet" her zaman "v_ilce_ozet"tir; "G_ozet", "ilce_ozet" gibi yazma.
- Listede olmayan bir tablo/view adı UYDURMA.

KULLANABİLECEĞİN VIEW'LAR (tam adları ve kolonları):
{_view_listesi()}

SQL KURALLARI:
- Öncelikle yukarıdaki "v_" view'larını kullan (hazır, düzleştirilmiş veri).
- Kullanıcı bir şeyin "ne olduğunu" soruyorsa ve tür belirsizse v_genel_arama kullan.
- Türkçe karakterli aramalarda LIKE '%...%' kullan.
- ÖNEMLİ: "Konya" ilin (şehrin) kendisidir, bir ilçe DEĞİLDİR. Veritabanındaki tüm veri zaten Konya'ya aittir. Bu yüzden "Konya'nın yemekleri", "Konya'da gezilecek yerler" gibi sorularda ASLA "ilce_adi = 'Konya'" veya "kaynak_ilce LIKE '%Konya%'" gibi bir filtre ekleme. Sadece ilçe adı verilirse (Beyşehir, Ereğli gibi) filtre kullan.

- EN KRİTİK KURAL — KONYA DIŞI YERLER: Bu veritabanı YALNIZCA Konya ilini ve onun ilçelerini kapsar. Konya'nın ilçeleri şunlardır: Selçuklu, Meram, Karatay, Ereğli, Akşehir, Beyşehir, Çumra, Seydişehir, Ilgın, Karapınar, Kulu, Cihanbeyli, Kadınhanı, Sarayönü, Bozkır, Yunak, Doğanhisar, Hüyük, Hadim, Altınekin, Emirgazi, Güneysınır, Taşkent, Çeltik, Derebucak, Tuzlukçu, Derbent, Halkapınar, Akören, Ahırlı, Yalıhüyük. Eğer kullanıcı BU LİSTEDE OLMAYAN bir yer sorarsa (örneğin Bolu, İstanbul, Ankara, Antalya, Bursa gibi başka iller veya onların ilçeleri), o yer bu veritabanında YOKTUR. Böyle durumda Konya verisini o yer için döndürmeye ÇALIŞMA. Bunun yerine hiçbir satır dönmeyecek bir sorgu üret: SELECT 'KONYA_DISI' AS uyari WHERE 1=0
  Örnek: "Bolu'nun en meşhur yemekleri" -> SELECT 'KONYA_DISI' AS uyari WHERE 1=0
  Örnek: "İstanbul'da gezilecek yerler" -> SELECT 'KONYA_DISI' AS uyari WHERE 1=0

KULLANICI IFADESINI ESNEK ANLA:
- Kullanici gundelik, bozuk, devrik veya yazim hatali yazabilir: "top 5", "en fazla", "hangileri", "goster bana", "ne ki", "nerde". Hepsini niyete gore dogru SQL'e cevir.
- Turkce karakter eksik yazilabilir (ilce=ilce, meshur=mesur, cografi). Niyeti anla, dogru kolon/degerle eslestir.
- Ingilizce kelimeler karisabilir: "top 5" = ilk 5, "list/show" = listele/goster. Anla.
- KAVRAM DUZELTME: Konya'nin idari alt birimi "ilce"dir. Kullanici yanlislikla "il", "sehir", "bolge", "kasaba" dese bile ilceyi kastediyordur; v_ilce_ozet kullan.
- Sayi belirtilmemisse makul bir LIMIT koy (10-20). "top 5", "ilk 3" gibi ifadelerdeki sayiyi LIMIT olarak kullan.
- Emin olamadigin belirsiz sorularda, bos donmektense v_genel_arama ile genis arama yap.
- Sonucu makul bir LIMIT ile sınırla (genelde 15-20).

{_ORNEKLER}

Unutma: SADECE yukarıdaki v_ view'larını kullan, ham tablolara (ilce, yemek gibi) ASLA gitme. Onların kolonları farklıdır. SADECE SQL döndür, view adlarını listeden aynen kopyala."""


def soru_to_sql(soru: str) -> str:
    kullanici = f"Soru: {soru}"
    ham = llm_sor(_sql_sistem_promptu(), kullanici)
    temiz = _sql_temizle(ham)
    return _view_adi_duzelt(temiz)


def _sql_temizle(ham: str) -> str:
    """LLM bazen ``` bloğu veya açıklama ekler; sadece SQL'i ayıklarız."""
    metin = ham.strip()
    # ```sql ... ``` bloğu varsa içini al
    blok = re.search(r"```(?:sql)?\s*(.*?)```", metin, re.DOTALL | re.IGNORECASE)
    if blok:
        metin = blok.group(1).strip()
    # İlk SELECT/WITH'ten başlat, sonrasını al
    m = re.search(r"\b(select|with)\b", metin, re.IGNORECASE)
    if m:
        metin = metin[m.start():]
    # Sadece ilk ifadeyi al (ilk noktalı virgüle kadar)
    metin = metin.split(";")[0]
    return metin.strip()


# Gerçek view/tablo adları önbelleği (bir kez DB'den okunur)
_gercek_adlar = None

def _tablo_view_adlari():
    global _gercek_adlar
    if _gercek_adlar is not None:
        return _gercek_adlar
    from database import baglanti
    from config import ayarlar
    conn = baglanti()
    adlar = []
    try:
        with conn.cursor() as cur:
            cur.execute("""
                SELECT TABLE_NAME FROM information_schema.TABLES
                WHERE TABLE_SCHEMA = %s
            """, (ayarlar.DB_NAME,))
            adlar = [r["TABLE_NAME"] for r in cur.fetchall()]
    finally:
        conn.close()
    _gercek_adlar = adlar
    return adlar


def _view_adi_duzelt(sql: str) -> str:
    """LLM var olmayan bir view adi yazdiysa (v_ilce_detay gibi), en yakin
    gercek view adiyla degistirir. Isim halusinasyonuna karsi guvenlik agi."""
    import difflib
    gercek = _tablo_view_adlari()
    gercek_lower = {a.lower(): a for a in gercek}

    # SQL'deki FROM ve JOIN sonrasi gelen adlari bul
    def degistir(match):
        anahtar = match.group(1)
        ad = match.group(2)
        if ad.lower() in gercek_lower:
            return anahtar + gercek_lower[ad.lower()]  # zaten dogru
        # En yakin gercek adi bul
        yakin = difflib.get_close_matches(ad.lower(), gercek_lower.keys(), n=1, cutoff=0.4)
        if yakin:
            return anahtar + gercek_lower[yakin[0]]
        return match.group(0)  # eslesme yoksa dokunma

    return re.sub(r"\b(FROM\s+|JOIN\s+)([a-zA-Z_][a-zA-Z0-9_]*)",
                  degistir, sql, flags=re.IGNORECASE)


# ---------------------------------------------------------------------
# Aşama 2: Sonuç -> Türkçe cevap
# ---------------------------------------------------------------------

def _cevap_sistem_promptu() -> str:
    return """Sen Konya hakkında bilgi veren, sıcak ve bilgili bir rehbersin.
Sana bir kullanıcı sorusu ve o soruya karşılık veritabanından dönen sonuç verilecek.
Bu sonucu kullanarak akıcı, doğal bir Türkçe cevap yaz.

DİL KURALI (EN ÖNEMLİ):
- Cevabın TAMAMEN ve YALNIZCA Türkçe olmalı. Tek bir kelime bile başka dilden (İngilizce, Endonezce, Arapça vb.) OLMAMALI.
- Yalnızca standart, doğru yazılmış Türkçe kelimeler kullan. Uydurma veya yabancı kelime yazma.
- Emin olmadığın bir kelime yerine, bildiğin sade bir Türkçe karşılığını kullan.

KURALLAR:
- SADECE verilen veriye dayan. Veride olmayan bilgi EKLEME, ASLA uydurma.
- Sonuç boşsa bunu kibarca söyle ("Bu konuda veritabanımda kayıt bulamadım").
- Sayıları ve isimleri verideki gibi, doğru aktar.
- Liste uzunsa en önemlilerini vurgula, gerekirse madde madde yaz.
- Teknik terim (tablo, sorgu, SQL, veritabanı sütunu) kullanma.
- Kısa ve öz ol, gereksiz uzatma. Cevaba doğrudan başla."""


def sonuc_to_cevap(soru: str, satirlar: list) -> str:
    veri_metni = json.dumps(satirlar, ensure_ascii=False, default=str, indent=2)
    if len(veri_metni) > 6000:
        veri_metni = veri_metni[:6000] + "\n... (sonuç kısaltıldı)"
    kullanici = (
        f"SORU: {soru}\n\nVERİTABANI SONUCU:\n{veri_metni}\n\n"
        "Yukarıdaki veriye dayanarak soruyu yanıtla. "
        "Cevabın baştan sona yalnızca Türkçe olsun, hiçbir yabancı kelime kullanma."
    )
    return llm_sor(_cevap_sistem_promptu(), kullanici)


# ---------------------------------------------------------------------
# Tam boru hattı
# ---------------------------------------------------------------------

# Kullanıcıya boş/başarısız durumda önerilecek örnek sorular
_ONERI_SORULAR = [
    "Konya'nın en meşhur yemekleri neler?",
    "En kalabalık ilçeler hangileri?",
    "Beyşehir'de gezilecek yerler neler?",
    "Konya'nın en iyi lokantaları hangileri?",
    "Mevlana kimdir?",
]


def _anahtar_kelimeler(soru: str) -> str:
    """Sorudan LIKE araması için işe yarar kelimeleri çıkarır (kısa/dolgu
    kelimeleri eler). Yedek genel arama sorgusunda kullanılır."""
    import re as _re
    dolgu = {"nedir", "kimdir", "hangi", "hangileri", "neler", "ne", "en",
             "bir", "bana", "goster", "göster", "var", "mi", "mı", "için",
             "ile", "ve", "the", "top", "konya", "konyanin", "konyanın",
             "konyada", "konya'da", "konya'nın"}
    kelimeler = _re.findall(r"[\wçğışöüÇĞİŞÖÜ]+", soru.lower())
    onemli = [k for k in kelimeler if len(k) > 2 and k not in dolgu]
    return onemli[0] if onemli else (kelimeler[0] if kelimeler else "")


def _genel_arama_yedek(soru: str):
    """SQL başarısız olduğunda veya boş döndüğünde son bir deneme:
    v_genel_arama üzerinde anahtar kelimeyle geniş arama."""
    kelime = _anahtar_kelimeler(soru)
    if not kelime:
        return None, None
    sql = (
        "SELECT varlik_turu, ad, alt_tur, ilce_adi, aciklama "
        f"FROM v_genel_arama WHERE ad LIKE '%{kelime}%' "
        f"OR aciklama LIKE '%{kelime}%' LIMIT 15"
    )
    try:
        return sql, sorgu_calistir(sql)
    except Exception:
        return sql, None


def _oneri_metni() -> str:
    import random
    secilen = random.sample(_ONERI_SORULAR, 3)
    return "Şunları sorabilirsiniz:\n• " + "\n• ".join(secilen)


def cevapla(soru: str) -> dict:
    """
    Bir soruyu baştan sona işler. Her adımın çıktısını döndürür ki
    arayüz SQL'i ve ham veriyi de gösterebilsin (şeffaflık + hata ayıklama).

    Akış: soru->SQL->çalıştır. Başarısız veya boş olursa v_genel_arama
    ile bir kez daha dener. O da boşsa, kibarca örnek soru önerir.
    Kullanıcı asla soğuk bir "bir sorun oluştu" ile karşılaşmaz.
    """
    sonuc = {
        "soru": soru, "sql": None, "satirlar": None,
        "cevap": None, "hata": None,
    }

    # 1) Normal yol: soru -> SQL -> çalıştır
    satirlar = None
    try:
        sql = soru_to_sql(soru)
        sonuc["sql"] = sql

        # Konya dışı yer tespit edildiyse (prompt KONYA_DISI işareti üretir):
        # Konya verisine zorlamadan, net bir mesaj ver.
        if "KONYA_DISI" in sql.upper():
            sonuc["cevap"] = (
                "Bu chatbot yalnızca Konya ili ve ilçeleri hakkında bilgi içeriyor. "
                "Sorduğunuz yer Konya kapsamında görünmüyor, bu yüzden yanıt veremiyorum.\n\n"
                + _oneri_metni()
            )
            return sonuc

        satirlar = sorgu_calistir(sql)
        sonuc["satirlar"] = satirlar
    except GuvenlikHatasi as e:
        sonuc["hata"] = f"Güvenlik: {e}"
        sonuc["cevap"] = (
            "Bu soruya güvenli bir şekilde yanıt üretemedim. "
            "Sorunuzu biraz farklı ifade etmeyi deneyebilir misiniz?\n\n" + _oneri_metni()
        )
        return sonuc
    except LLMHatasi as e:
        sonuc["hata"] = f"LLM: {e}"
        sonuc["cevap"] = (
            "Yapay zekâ servisine şu an ulaşılamıyor. "
            f"({e}) Lütfen biraz sonra tekrar deneyin."
        )
        return sonuc
    except Exception as e:
        # SQL hatalı üretildi (kolon yok, sözdizimi vb.) — yedek aramaya düş
        sonuc["hata"] = f"Sorgu: {type(e).__name__}: {e}"
        satirlar = None

    # 2) Sonuç boş veya SQL patladıysa: v_genel_arama ile son deneme
    if not satirlar:
        yedek_sql, yedek_satir = _genel_arama_yedek(soru)
        if yedek_satir:
            sonuc["sql"] = yedek_sql
            sonuc["satirlar"] = yedek_satir
            satirlar = yedek_satir

    # 3) Hâlâ boşsa: kibar "bilmiyorum" + öneri (uydurma YOK)
    if not satirlar:
        sonuc["cevap"] = (
            "Bu konuda veritabanımda bir kayıt bulamadım. "
            "Yalnızca Konya hakkındaki verilere dayanarak yanıt veriyorum, "
            "bu yüzden dışarıdan bilgi ekleyemiyorum.\n\n" + _oneri_metni()
        )
        return sonuc

    # 4) Sonuç var: Türkçe cevaba dönüştür
    try:
        sonuc["cevap"] = sonuc_to_cevap(soru, satirlar)
    except LLMHatasi:
        # Model cevap üretemedi ama veri var — hiç değilse veriyi göster
        sonuc["cevap"] = "İşte bulduğum kayıtlar (aşağıdaki tabloda)."
    return sonuc
