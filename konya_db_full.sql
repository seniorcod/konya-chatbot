-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: konya_db
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.3

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `konya_db`
--

/*!40000 DROP DATABASE IF EXISTS `konya_db`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `konya_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `konya_db`;

--
-- Table structure for table `cografi_olusum`
--

DROP TABLE IF EXISTS `cografi_olusum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cografi_olusum` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(120) COLLATE utf8mb4_turkish_ci NOT NULL,
  `tur` enum('gol','akarsu','dag','ova','magara','sellale','obruk','kaplica','baraj','tabiat_parki','kanyon','sazlik') COLLATE utf8mb4_turkish_ci NOT NULL,
  `ilce_id` smallint unsigned DEFAULT NULL,
  `yukseklik_m` smallint unsigned DEFAULT NULL COMMENT 'Dağ zirve yüksekliği veya şelale yüksekliği',
  `alan_km2` decimal(9,2) DEFAULT NULL COMMENT 'Göl/ova/sazlık alanı',
  `uzunluk_km` decimal(8,2) DEFAULT NULL COMMENT 'Akarsu veya mağara uzunluğu',
  `derinlik_m` smallint unsigned DEFAULT NULL,
  `koruma_statusu` varchar(120) COLLATE utf8mb4_turkish_ci DEFAULT NULL COMMENT 'Milli park, RAMSAR, tabiat parkı vb.',
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`),
  KEY `ilce_id` (`ilce_id`),
  CONSTRAINT `cografi_olusum_ibfk_1` FOREIGN KEY (`ilce_id`) REFERENCES `ilce` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Doğal coğrafi oluşumlar: göl, dağ, obruk, mağara, ova';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cografi_olusum`
--

LOCK TABLES `cografi_olusum` WRITE;
/*!40000 ALTER TABLE `cografi_olusum` DISABLE KEYS */;
INSERT INTO `cografi_olusum` VALUES (1,'Beyşehir Gölü','gol',6,NULL,650.00,NULL,10,'Beyşehir Gölü Milli Parkı','Türkiye\'nin en büyük tatlı su göllerinden biri; içme suyu ve sulama açısından hayati öneme sahiptir.'),(2,'Tuz Gölü (Konya kesimi)','gol',12,NULL,1500.00,NULL,2,'Özel Çevre Koruma Bölgesi','Türkiye tuz ihtiyacının büyük bölümünün karşılandığı sığ tuzlu göl; Cihanbeyli kıyısı Konya sınırındadır.'),(3,'Akşehir Gölü','gol',5,NULL,150.00,NULL,3,NULL,'Kuraklık ve aşırı su çekimi nedeniyle ciddi biçimde küçülmüş göl.'),(4,'Meke Gölü','gol',10,NULL,0.50,NULL,12,'Tabiat Anıtı','Volkanik krater içinde oluşmuş, \"dünyanın nazar boncuğu\" olarak anılan göl; son yıllarda büyük ölçüde kurumuştur.'),(5,'Acıgöl (Karapınar)','gol',10,NULL,0.30,NULL,15,'Tabiat Anıtı','Karapınar volkanik alanında yer alan krater gölü.'),(6,'Kızören Obruğu','obruk',20,NULL,NULL,NULL,145,NULL,'Konya Kapalı Havzası\'nın en bilinen doğal obruklarından biri.'),(7,'Kızılören Obruğu','obruk',2,NULL,NULL,NULL,60,NULL,'Karst erimesiyle oluşmuş derin obruk.'),(8,'Timraş Obruğu','obruk',10,NULL,NULL,NULL,60,NULL,'Karapınar obruk kuşağındaki başlıca oluşumlardan.'),(9,'Erenler Dağı (Loras)','dag',8,2319,NULL,NULL,NULL,NULL,'Seydişehir-Meram hattındaki yüksek zirve; kış sporları potansiyeli vardır.'),(10,'Sultan Dağları','dag',5,2610,NULL,NULL,NULL,NULL,'Akşehir-Doğanhisar hattında uzanan, Konya\'nın kuzeybatı sınırını çizen sıradağ.'),(11,'Bolkar Dağları (Konya kesimi)','dag',28,3524,NULL,NULL,NULL,NULL,'Orta Toroslar\'ın bir parçası; Halkapınar-Ereğli güneyinde yer alır.'),(12,'Takkeli Dağ','dag',1,1750,NULL,NULL,NULL,NULL,'Sille yakınındaki, silüetiyle Konya\'nın simgelerinden sayılan dağ.'),(13,'Konya Ovası','ova',7,1000,NULL,NULL,NULL,NULL,'Türkiye\'nin tahıl ambarı olarak anılan geniş kapalı havza ovası.'),(14,'Tınaztepe Mağarası','magara',8,NULL,NULL,2.50,NULL,NULL,'Sarkıt, dikit ve yeraltı gölleriyle ünlü, ziyarete açık mağara.'),(15,'Balatini Mağarası','magara',25,NULL,NULL,1.20,NULL,NULL,'Derebucak Çamlık mağara sistemi içinde yer alır.'),(16,'Körükini Mağarası','magara',25,NULL,NULL,1.00,NULL,NULL,'Yeraltı suyu akışıyla oluşmuş, içinden dere geçen mağara.'),(17,'Yerköprü Şelalesi','sellale',19,25,NULL,NULL,NULL,NULL,'Göksu Nehri üzerinde travertenlerle şekillenmiş doğal şelale.'),(18,'Kuğulu (Mavi Boğaz) Şelalesi','sellale',6,NULL,NULL,NULL,NULL,NULL,'Beyşehir çevresindeki doğa turizmi noktalarından.'),(19,'Ilgın Kaplıcası','kaplica',9,NULL,NULL,NULL,NULL,NULL,'Romatizmal rahatsızlıklar için tercih edilen, tarihi geçmişi olan termal tesis.'),(20,'Beyşehir Gölü Milli Parkı','tabiat_parki',6,NULL,860.00,NULL,NULL,'Milli Park','Göl ve çevresindeki adaları, tarihi kalıntıları kapsayan koruma alanı.'),(21,'Meram Bağları Tabiat Parkı','tabiat_parki',2,NULL,NULL,NULL,NULL,'Tabiat Parkı','Şehir içi rekreasyon ve doğa koruma alanı.'),(22,'Çarşamba Çayı','akarsu',7,NULL,NULL,120.00,NULL,NULL,'Beyşehir Gölü çıkışlı, Konya Ovası\'nı sulayan başlıca akarsu.'),(23,'Göksu Nehri (yukarı havza)','akarsu',19,NULL,NULL,90.00,NULL,NULL,'Toroslar\'dan doğup Akdeniz\'e ulaşan nehrin Konya\'daki yukarı havzası.'),(24,'Suğla Gölü','gol',8,NULL,60.00,NULL,4,NULL,'Mevsimlik olarak genişleyip daralan, sulama amaçlı kullanılan göl.'),(25,'Kızılören Sazlığı','sazlik',2,NULL,5.00,NULL,NULL,NULL,'Kuş gözlemciliği açısından değerli sulak alan.'),(26,'Çavuşçu Gölü','gol',9,NULL,25.00,NULL,8,NULL,'Ilgın yakınlarındaki tatlı su gölü. Sazlıkları su kuşları için önemli bir üreme alanıdır.'),(27,'Apa Barajı','baraj',7,NULL,12.00,NULL,NULL,NULL,'Çarşamba Çayı üzerinde kurulu, Çumra ovasının sulamasında kritik rol oynayan baraj.'),(28,'Altınapa Barajı','baraj',2,NULL,4.50,NULL,NULL,NULL,'Konya şehir merkezinin içme suyu ve sulama ihtiyacına katkı sağlayan baraj; Meram\'a yakınlığıyla mesire alanı olarak da kullanılır.'),(29,'Göksu Kanyonu (Yerköprü kesimi)','kanyon',19,NULL,NULL,20.00,NULL,NULL,'Göksu Nehri\'nin Toroslar\'ı yararak oluşturduğu derin vadi; Yerköprü Şelalesi bu kesimdedir.'),(30,'Kulu Düden Gölü','gol',11,NULL,8.00,NULL,3,NULL,'Kulu yakınlarındaki sığ tuzlu göl; flamingoların da uğradığı bir sulak alandır.'),(31,'Bozdağ','dag',24,1900,NULL,NULL,NULL,NULL,'Çeltik ve çevresine hâkim, İç Anadolu\'nun kuzeybatı sınırındaki yükselti.'),(32,'Obruk Platosu','ova',10,NULL,NULL,NULL,NULL,NULL,'Karapınar ve çevresinde, karstik çözünme sonucu çok sayıda obruğun oluştuğu düzlük. Yeraltı suyu çekildikçe yeni obruklar açılmaya devam etmektedir.'),(33,'Suludere (Susuz) Şelalesi','sellale',25,NULL,NULL,NULL,NULL,NULL,'Derebucak\'ın ormanlık kesimindeki şelale; mağara sistemine yakınlığıyla birlikte gezilir.'),(34,'Karapınar Kum Tepeleri','ova',10,NULL,NULL,NULL,NULL,'Erozyonla mücadele sahası','Rüzgâr erozyonuyla oluşmuş kumul alanı. Ağaçlandırma çalışmalarıyla büyük ölçüde durdurulmuş, erozyonla mücadelede örnek gösterilen bir saha hâline gelmiştir.'),(35,'Beyşehir Gölü Kızıldağ Milli Parkı','tabiat_parki',6,NULL,NULL,NULL,NULL,'Milli park','Göl kıyısı ve sedir ormanlarını kapsayan koruma alanı.');
/*!40000 ALTER TABLE `cografi_olusum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donem`
--

DROP TABLE IF EXISTS `donem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donem` (
  `id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(80) COLLATE utf8mb4_turkish_ci NOT NULL,
  `baslangic_yil` smallint DEFAULT NULL COMMENT 'Negatif değer M.Ö. anlamındadır',
  `bitis_yil` smallint DEFAULT NULL,
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ad` (`ad`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Konya tarihinde iz bırakan medeniyet/dönemler';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donem`
--

LOCK TABLES `donem` WRITE;
/*!40000 ALTER TABLE `donem` DISABLE KEYS */;
INSERT INTO `donem` VALUES (1,'Neolitik Dönem',-7400,-5200,'Çatalhöyük ile temsil edilen, yerleşik tarım toplumunun ilk örneklerinden.'),(2,'Kalkolitik ve Tunç Çağı',-5200,-1650,'Höyük yerleşimlerinin çoğaldığı, madenciliğin başladığı dönem.'),(3,'Hitit Dönemi',-1650,-1200,'Eflatunpınar ve İvriz gibi anıtsal su ve kaya eserleri bu döneme uzanır.'),(4,'Frig ve Geç Hitit Dönemi',-1200,-546,'Bölgede beylikler ve yerel krallıklar dönemi.'),(5,'Helenistik ve Roma Dönemi',-333,395,'Iconium (Konya) adıyla önemli bir yol kavşağı kenti.'),(6,'Bizans Dönemi',395,1071,'Erken Hristiyanlığın Anadolu\'daki merkezlerinden; Sille ve Kilistra bu dönemin izlerini taşır.'),(7,'Anadolu Selçuklu Dönemi',1077,1308,'Konya\'nın başkent olduğu, medrese ve külliyelerle şekillendiği altın çağ.'),(8,'Karamanoğulları Dönemi',1250,1487,'Selçuklu sonrası bölgeye hâkim olan Türkmen beyliği.'),(9,'Osmanlı Dönemi',1467,1922,'Karaman Eyaleti merkezi olarak idari önemini koruduğu dönem.'),(10,'Cumhuriyet Dönemi',1923,NULL,'Tarım, sanayi ve üniversite kenti kimliğinin geliştiği dönem.');
/*!40000 ALTER TABLE `donem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `el_sanati`
--

DROP TABLE IF EXISTS `el_sanati`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `el_sanati` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(120) COLLATE utf8mb4_turkish_ci NOT NULL,
  `ilce_id` smallint unsigned DEFAULT NULL,
  `malzeme` varchar(120) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `durum` enum('yasiyor','kaybolmak_uzere','kayboldu') COLLATE utf8mb4_turkish_ci DEFAULT 'yasiyor',
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`),
  KEY `ilce_id` (`ilce_id`),
  CONSTRAINT `el_sanati_ibfk_1` FOREIGN KEY (`ilce_id`) REFERENCES `ilce` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Geleneksel el sanatları';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `el_sanati`
--

LOCK TABLES `el_sanati` WRITE;
/*!40000 ALTER TABLE `el_sanati` DISABLE KEYS */;
INSERT INTO `el_sanati` VALUES (1,'Ladik Halısı',14,'Yün, doğal kök boya','kaybolmak_uzere','Kendine özgü mihrap desenleri ve lale motifleriyle tanınan, koleksiyon değeri yüksek halı türü.'),(2,'Sille Çömlekçiliği',1,'Kil','kaybolmak_uzere','Sille toprağından üretilen geleneksel testi ve çanaklar.'),(3,'Sille Taş İşçiliği',1,'Sille taşı','yasiyor','Bölgeye özgü yeşilimsi volkanik taşın yapı ve süslemede kullanımı.'),(4,'Ahşap Oymacılığı (Selçuklu Kapı ve Rahleleri)',3,'Ceviz, abanoz','yasiyor','Selçuklu geometrik geçmelerinin sürdürüldüğü ahşap işçiliği.'),(5,'Bakırcılık',3,'Bakır','yasiyor','Tarihi çarşıdaki bakırcılar arastasında sürdürülen dövme bakır üretimi.'),(6,'Keçecilik',3,'Yün','kaybolmak_uzere','Mevlevî sikkesi ve keçe seccadeleriyle özdeşleşmiş zanaat.'),(7,'Yemenicilik (Mest ve Yemeni)',3,'Deri','kaybolmak_uzere','El dikişi geleneksel ayakkabı üretimi.'),(8,'Ebru ve Hat Sanatı',3,'Kâğıt, boya, mürekkep','yasiyor','Mevlevî kültürüyle birlikte gelişen klasik kitap sanatları.'),(9,'Çini ve Seramik',3,'Kuvars, kil','yasiyor','Selçuklu çini geleneğinin çağdaş atölyelerde sürdürülmesi.'),(10,'Kilim Dokumacılığı',23,'Yün','kaybolmak_uzere','Toros yaylalarında dokunan geometrik desenli kilimler.'),(11,'Semercilik',15,'Ahşap, deri, keçe','kayboldu','Hayvan gücüyle taşımacılığın azalmasıyla neredeyse yok olmuş zanaat.'),(12,'Gümüş İşlemeciliği',3,'Gümüş','yasiyor','Telkâri ve kalem işi tekniğiyle takı ve süs eşyası üretimi.'),(13,'Sepetçilik',6,'Söğüt dalı, saz','kaybolmak_uzere','Beyşehir Gölü çevresinde sazdan hasır ve sepet örülmesi.');
/*!40000 ALTER TABLE `el_sanati` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `etkinlik`
--

DROP TABLE IF EXISTS `etkinlik`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `etkinlik` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(150) COLLATE utf8mb4_turkish_ci NOT NULL,
  `ilce_id` smallint unsigned DEFAULT NULL,
  `tur` enum('anma','festival','fuar','senlik','spor','kultur_sanat') COLLATE utf8mb4_turkish_ci NOT NULL,
  `baslangic_ay` tinyint unsigned DEFAULT NULL,
  `bitis_ay` tinyint unsigned DEFAULT NULL,
  `periyot` enum('yillik','iki_yillik','tek_seferlik') COLLATE utf8mb4_turkish_ci DEFAULT 'yillik',
  `ilk_yil` smallint unsigned DEFAULT NULL,
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`),
  KEY `ilce_id` (`ilce_id`),
  CONSTRAINT `etkinlik_ibfk_1` FOREIGN KEY (`ilce_id`) REFERENCES `ilce` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Festival, fuar, anma törenleri';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `etkinlik`
--

LOCK TABLES `etkinlik` WRITE;
/*!40000 ALTER TABLE `etkinlik` DISABLE KEYS */;
INSERT INTO `etkinlik` VALUES (1,'Şeb-i Arûs (Vuslat Yıldönümü) Anma Törenleri',3,'anma',12,12,'yillik',1954,'Mevlânâ\'nın vefat yıldönümü olan 17 Aralık\'ta doruğa ulaşan, sema törenleri ve konferanslarla dolu uluslararası program.'),(2,'Uluslararası Nasreddin Hoca Şenliği',5,'senlik',7,7,'yillik',1959,'Akşehir\'de her temmuz düzenlenen mizah, tiyatro ve karikatür şenliği.'),(3,'Uluslararası Konya Mistik Müzik Festivali',3,'kultur_sanat',9,9,'yillik',2004,'Farklı kültürlerden manevi müzik topluluklarını buluşturan festival.'),(4,'Konya Kitap Fuarı',1,'fuar',8,9,'yillik',2010,'Yayınevleri ve yazarları buluşturan, yüz binlerce ziyaretçi çeken fuar.'),(5,'Konya Tarım Fuarı',1,'fuar',3,3,'yillik',2001,'Tarım makineleri ve teknolojileri alanında Türkiye\'nin büyük fuarlarından.'),(6,'Beyşehir Göl ve Su Ürünleri Festivali',6,'festival',8,8,'yillik',NULL,'Göl kültürü, balıkçılık ve yerel ürünlerin tanıtıldığı yaz festivali.'),(7,'Karapınar Kavun Festivali',10,'festival',8,8,'yillik',NULL,'Yörenin sarı kavununun tanıtıldığı hasat şenliği.'),(8,'Bozkır Kültür ve Ceviz Şenliği',15,'senlik',9,9,'yillik',NULL,'Ceviz hasadı döneminde düzenlenen yöresel şenlik.'),(9,'Akşehir Kiraz Festivali',5,'festival',6,6,'yillik',NULL,'Coğrafi işaretli Akşehir kirazının tanıtım etkinliği.'),(10,'V. İslami Dayanışma Oyunları',1,'spor',8,8,'tek_seferlik',2022,'2022\'de Konya\'nın ev sahipliği yaptığı, 50\'den fazla ülkenin katıldığı çok sporlu uluslararası organizasyon.'),(11,'Çatalhöyük Kazı Sezonu Etkinlikleri',7,'kultur_sanat',7,9,'yillik',1961,'Kazı sezonu boyunca düzenlenen halka açık tanıtım ve gezi programları.'),(12,'Konya Bilim Festivali',1,'kultur_sanat',5,5,'yillik',2014,'Bilim Merkezi öncülüğünde düzenlenen atölye ve gösteri programı.');
/*!40000 ALTER TABLE `etkinlik` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gelenek`
--

DROP TABLE IF EXISTS `gelenek`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gelenek` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(120) COLLATE utf8mb4_turkish_ci NOT NULL,
  `tur` enum('dugun','bayram','komsuluk','inanis','oyun','yemek_adabi','mevsimlik') COLLATE utf8mb4_turkish_ci NOT NULL,
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Konya yöresine ait gelenek, görenek ve âdetler';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gelenek`
--

LOCK TABLES `gelenek` WRITE;
/*!40000 ALTER TABLE `gelenek` DISABLE KEYS */;
INSERT INTO `gelenek` VALUES (1,'Sema Töreni (Mukabele)','inanis','Mevlevî geleneğinde, semazenlerin dönerek icra ettiği, 2008\'de UNESCO Somut Olmayan Kültürel Miras listesine alınmış tören.'),(2,'Arabaşı Gecesi','komsuluk','Kış aylarında komşuların sırayla ev sahipliği yaptığı, arabaşı yenen sohbet geceleri.'),(3,'Ferfene (Sıra Gecesi)','komsuluk','Gençlerin masrafı paylaşarak düzenlediği, sohbet ve türküyle geçen kış toplantısı.'),(4,'Okuntu Dağıtma','dugun','Düğün davetinin havlu, mendil veya şeker ile ev ev iletilmesi geleneği.'),(5,'Kına Gecesi','dugun','Gelinin eline kına yakılırken türküler söylenen, kadınlara özgü tören.'),(6,'Düğün Pilavı Çekme','dugun','Düğün sabahı büyük kazanlarda pilav ve etin köy meydanında pişirilip dağıtılması.'),(7,'Helva Sohbetleri','komsuluk','Uzun kış gecelerinde helva kavrularak yapılan sohbet meclisleri.'),(8,'Ahilik ve Esnaf Duası','yemek_adabi','Çarşı esnafının sabah ilk siftahı ve ahlak kurallarını gözettiği geleneksel düzen.'),(9,'Hıdrellez','mevsimlik','6 Mayıs\'ta baharın gelişinin dilek tutularak ve mesireye çıkılarak kutlanması.'),(10,'Bağ Bozumu','mevsimlik','Eylül-ekim aylarında ailece üzüm toplanıp pekmez kaynatılması.'),(11,'Yağmur Duası','inanis','Kuraklık dönemlerinde kırda toplu olarak yapılan dua ve ardından yemek verilmesi.'),(12,'Aşure Dağıtma','bayram','Muharrem ayında pişirilen aşurenin komşulara ve akrabalara dağıtılması.'),(13,'Sağdıçlık','dugun','Damadın en yakın arkadaşının düğün boyunca sorumluluk üstlenmesi.'),(14,'Mevlevî Sofra Adabı','yemek_adabi','Dergâh mutfağında sessizlik, paylaşım ve ölçülülüğü esas alan yemek düzeni.');
/*!40000 ALTER TABLE `gelenek` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `iklim_aylik`
--

DROP TABLE IF EXISTS `iklim_aylik`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `iklim_aylik` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ay` tinyint unsigned NOT NULL COMMENT '1=Ocak ... 12=Aralık',
  `ay_adi` varchar(12) COLLATE utf8mb4_turkish_ci NOT NULL,
  `ort_sicaklik_c` decimal(4,1) DEFAULT NULL,
  `ort_max_sicaklik_c` decimal(4,1) DEFAULT NULL,
  `ort_min_sicaklik_c` decimal(4,1) DEFAULT NULL,
  `ort_yagis_mm` decimal(5,1) DEFAULT NULL,
  `ort_gunesli_saat` decimal(4,1) DEFAULT NULL,
  `yagisli_gun_sayisi` decimal(4,1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ay` (`ay`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Konya merkez uzun yıllar aylık iklim ortalamaları (MGM)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `iklim_aylik`
--

LOCK TABLES `iklim_aylik` WRITE;
/*!40000 ALTER TABLE `iklim_aylik` DISABLE KEYS */;
INSERT INTO `iklim_aylik` VALUES (1,1,'Ocak',0.2,4.9,-3.9,35.0,3.1,10.5),(2,2,'Şubat',1.7,7.0,-3.1,28.0,4.2,9.8),(3,3,'Mart',5.8,12.0,0.0,29.0,5.4,10.2),(4,4,'Nisan',11.0,17.5,4.4,40.0,6.7,11.5),(5,5,'Mayıs',15.7,22.5,8.3,44.0,8.4,11.0),(6,6,'Haziran',20.3,27.3,12.0,24.0,10.2,6.5),(7,7,'Temmuz',23.8,30.9,15.2,7.0,11.5,2.4),(8,8,'Ağustos',23.4,30.7,14.8,5.0,10.9,1.9),(9,9,'Eylül',18.8,26.6,10.4,12.0,9.3,3.5),(10,10,'Ekim',12.9,20.2,5.9,32.0,6.9,6.8),(11,11,'Kasım',6.6,13.2,1.0,32.0,5.0,7.4),(12,12,'Aralık',2.1,6.6,-1.9,42.0,3.0,10.9);
/*!40000 ALTER TABLE `iklim_aylik` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ilce`
--

DROP TABLE IF EXISTS `ilce`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ilce` (
  `id` smallint unsigned NOT NULL,
  `ad` varchar(60) COLLATE utf8mb4_turkish_ci NOT NULL COMMENT 'İlçe adı',
  `tur` enum('merkez','tasra') COLLATE utf8mb4_turkish_ci NOT NULL COMMENT 'merkez = büyükşehir merkez ilçesi',
  `plaka_alt_kod` varchar(10) COLLATE utf8mb4_turkish_ci DEFAULT NULL COMMENT 'İlçe posta/idari kısa kodu',
  `nufus` int unsigned DEFAULT NULL COMMENT 'Yaklaşık toplam nüfus (TÜİK ADNKS, ~2023)',
  `yuzolcumu_km2` decimal(9,2) DEFAULT NULL COMMENT 'Yüzölçümü (km²)',
  `rakim_m` smallint unsigned DEFAULT NULL COMMENT 'İlçe merkezi rakımı (metre)',
  `merkeze_uzaklik_km` smallint unsigned DEFAULT NULL COMMENT 'Konya il merkezine karayolu uzaklığı (km)',
  `ilce_olus_yili` smallint unsigned DEFAULT NULL COMMENT 'İlçe statüsü kazandığı yıl',
  `belediye_sayisi` tinyint unsigned DEFAULT NULL,
  `mahalle_sayisi` smallint unsigned DEFAULT NULL,
  `enlem` decimal(9,6) DEFAULT NULL,
  `boylam` decimal(9,6) DEFAULT NULL,
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ad` (`ad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Konya iline bağlı 31 ilçe';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ilce`
--

LOCK TABLES `ilce` WRITE;
/*!40000 ALTER TABLE `ilce` DISABLE KEYS */;
INSERT INTO `ilce` VALUES (1,'Selçuklu','merkez',NULL,700000,3060.00,1030,0,1987,NULL,NULL,NULL,NULL,'Konya\'nın en kalabalık merkez ilçesi. Üniversiteler, hastaneler ve iş merkezleri burada yoğunlaşır. Sille, Bosna Hersek ve Yazır önemli yerleşimleridir.'),(2,'Meram','merkez',NULL,350000,2270.00,1050,0,1987,NULL,NULL,NULL,NULL,'Bağ-bahçe kültürüyle bilinen merkez ilçe. Meram Bağları, Mevlana\'nın yaşadığı çevre, Kilistra Antik Kenti ve Sahip Ata Külliyesi buradadır.'),(3,'Karatay','merkez',NULL,300000,4270.00,1020,0,1987,NULL,NULL,NULL,NULL,'Tarihi çekirdeğin büyük bölümünü barındırır: Mevlana Müzesi, Karatay Medresesi, İnce Minareli Medrese, Alaeddin Tepesi çevresi.'),(4,'Ereğli','tasra',NULL,150000,2200.00,1050,150,1871,NULL,NULL,NULL,NULL,'Konya\'nın en büyük taşra ilçesi. İvriz Kaya Anıtı, tekstil ve tarım sanayii ile öne çıkar. Ereğli beyaz kirazı meşhurdur.'),(5,'Akşehir','tasra',NULL,95000,1580.00,1000,135,1923,NULL,NULL,NULL,NULL,'Nasreddin Hoca\'nın türbesinin bulunduğu ilçe. Akşehir kirazı ve Akşehir Gölü ile bilinir.'),(6,'Beyşehir','tasra',NULL,75000,2100.00,1130,90,1923,NULL,NULL,NULL,NULL,'Türkiye\'nin en büyük tatlı su göllerinden Beyşehir Gölü\'nün kıyısında. Eşrefoğlu Camii (UNESCO) buradadır.'),(7,'Çumra','tasra',NULL,65000,1900.00,1010,45,1926,NULL,NULL,NULL,NULL,'Çatalhöyük Neolitik Kenti\'nin bulunduğu ilçe. Konya Ovası\'nın en verimli tarım alanlarına sahiptir.'),(8,'Seydişehir','tasra',NULL,65000,1500.00,1120,90,1923,NULL,NULL,NULL,NULL,'Alüminyum tesisleri (Eti Alüminyum) ve boksit madenciliği ile sanayi ilçesi. Tınaztepe Mağarası çevrededir.'),(9,'Ilgın','tasra',NULL,50000,1900.00,1030,90,1923,NULL,NULL,NULL,NULL,'Kaplıcaları ve linyit yatakları ile bilinir. Ilgın Kaplıcaları termal turizm merkezidir.'),(10,'Karapınar','tasra',NULL,50000,3000.00,1000,95,1926,NULL,NULL,NULL,NULL,'Obrukları, Meke Gölü ve Acıgöl volkanik oluşumları ile ünlüdür. Erozyonla mücadele başarısıyla anılır.'),(11,'Kulu','tasra',NULL,50000,1500.00,1000,150,1954,NULL,NULL,NULL,NULL,'Avrupa\'ya (özellikle İsveç) yoğun göç vermiş ilçe. Düden Gölü çevresindedir.'),(12,'Cihanbeyli','tasra',NULL,45000,3900.00,970,100,1926,NULL,NULL,NULL,NULL,'Tuz Gölü\'nün güneybatı kıyısında yer alır. Tuz üretimi ve tahıl tarımı önemlidir.'),(13,'Kadınhanı','tasra',NULL,30000,1450.00,1050,55,1953,NULL,NULL,NULL,NULL,'Selçuklu dönemi kervan yolları üzerinde kurulmuş, adını bir hanımın yaptırdığı handan alan ilçe.'),(14,'Sarayönü','tasra',NULL,25000,1200.00,1010,45,1953,NULL,NULL,NULL,NULL,'Tahıl tarımı ve hayvancılık ilçesi. Ladik (Halıcı) yerleşimi ile bilinir.'),(15,'Bozkır','tasra',NULL,22000,1500.00,1150,110,1923,NULL,NULL,NULL,NULL,'Toroslar\'ın eteğinde, ceviz ve elma üretimiyle ünlü dağlık ilçe. Hadim-Bozkır yaylaları meşhurdur.'),(16,'Yunak','tasra',NULL,20000,1900.00,1050,140,1953,NULL,NULL,NULL,NULL,'Tahıl ve şekerpancarı üretimi yapılan kuzeybatı ilçesi.'),(17,'Doğanhisar','tasra',NULL,15000,750.00,1200,105,1953,NULL,NULL,NULL,NULL,'Sultan Dağları eteğinde, meyvecilik ve arıcılık yapılan ilçe.'),(18,'Hüyük','tasra',NULL,15000,700.00,1130,100,1990,NULL,NULL,NULL,NULL,'Beyşehir Gölü kıyısında, adını höyüklerinden alan ilçe.'),(19,'Hadim','tasra',NULL,13000,1200.00,1550,120,1923,NULL,NULL,NULL,NULL,'Toros dağlarındaki yüksek rakımlı ilçe; Yerköprü Şelalesi ve yaylalarıyla bilinir.'),(20,'Altınekin','tasra',NULL,12000,1100.00,1000,60,1987,NULL,NULL,NULL,NULL,'Tahıl ve şekerpancarı tarımı yapılan ova ilçesi.'),(21,'Emirgazi','tasra',NULL,9000,700.00,1000,145,1990,NULL,NULL,NULL,NULL,'Karapınar-Ereğli hattında, hayvancılık ve tahıl ilçesi.'),(22,'Güneysınır','tasra',NULL,9000,600.00,1150,75,1990,NULL,NULL,NULL,NULL,'Çumra\'dan ayrılarak kurulmuş, bağcılık ve pekmez üretimiyle bilinen ilçe.'),(23,'Taşkent','tasra',NULL,7000,600.00,1600,140,1989,NULL,NULL,NULL,NULL,'Toroslar\'ın yüksek kesiminde; elma, ceviz ve yaylacılık öne çıkar.'),(24,'Çeltik','tasra',NULL,7000,600.00,1000,150,1990,NULL,NULL,NULL,NULL,'Yunak yakınında tahıl üretimi yapılan küçük ilçe.'),(25,'Derebucak','tasra',NULL,6000,700.00,1200,120,1990,NULL,NULL,NULL,NULL,'Körükini ve Balatini mağaraları ile Çamlık Mağaraları buradadır.'),(26,'Tuzlukçu','tasra',NULL,6000,400.00,1000,160,1990,NULL,NULL,NULL,NULL,'Akşehir yakınında tarım ilçesi.'),(27,'Derbent','tasra',NULL,5000,400.00,1250,80,1990,NULL,NULL,NULL,NULL,'Ilgın-Selçuklu arasında, dağlık ve ormanlık ilçe.'),(28,'Halkapınar','tasra',NULL,5000,600.00,1150,175,1990,NULL,NULL,NULL,NULL,'Ereğli yakınında, Toros eteklerinde su kaynaklarıyla bilinen ilçe.'),(29,'Akören','tasra',NULL,5000,500.00,1200,65,1989,NULL,NULL,NULL,NULL,'Meram güneyinde bağcılık ve hayvancılık ilçesi.'),(30,'Ahırlı','tasra',NULL,4500,400.00,1200,105,1990,NULL,NULL,NULL,NULL,'Bozkır yakınlarında, orman ve tarım ilçesi.'),(31,'Yalıhüyük','tasra',NULL,1500,150.00,1250,110,1990,NULL,NULL,NULL,NULL,'Türkiye\'nin nüfusu en az ilçelerinden biri; höyüğünden adını alır.');
/*!40000 ALTER TABLE `ilce` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `malzeme`
--

DROP TABLE IF EXISTS `malzeme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `malzeme` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(80) COLLATE utf8mb4_turkish_ci NOT NULL,
  `tur` enum('et','sebze','meyve','tahil','baklagil','sut_urunu','baharat','yag','kuruyemis','tatlandirici','diger') COLLATE utf8mb4_turkish_ci NOT NULL,
  `yerel_mi` tinyint(1) DEFAULT '1' COMMENT 'Konya yöresinde yetişen/üretilen bir ürün mü',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ad` (`ad`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `malzeme`
--

LOCK TABLES `malzeme` WRITE;
/*!40000 ALTER TABLE `malzeme` DISABLE KEYS */;
INSERT INTO `malzeme` VALUES (1,'Kuzu eti','et',1),(2,'Dana kıyma','et',1),(3,'Tavuk','et',1),(4,'Kuru bamya','sebze',1),(5,'Soğan','sebze',1),(6,'Domates','sebze',1),(7,'Yeşil biber','sebze',1),(8,'Maydanoz','sebze',1),(9,'Sakız kabağı','sebze',1),(10,'Patates','sebze',1),(11,'Sarımsak','sebze',1),(12,'Buğday unu','tahil',1),(13,'İnce bulgur','tahil',1),(14,'Pilavlık bulgur','tahil',1),(15,'Pirinç','tahil',0),(16,'Yarma buğday','tahil',1),(17,'İrmik','tahil',1),(18,'Nohut','baklagil',1),(19,'Kırmızı mercimek','baklagil',1),(20,'Kuru fasulye','baklagil',1),(21,'Yoğurt','sut_urunu',1),(22,'Tereyağı','yag',1),(23,'Beyaz peynir','sut_urunu',1),(24,'Tulum peyniri','sut_urunu',1),(25,'Süt','sut_urunu',1),(26,'Kaymak','sut_urunu',1),(27,'Ayçiçek yağı','yag',1),(28,'Kuyruk yağı','yag',1),(29,'Tuz','baharat',1),(30,'Karabiber','baharat',0),(31,'Pul biber','baharat',1),(32,'Nane','baharat',1),(33,'Kekik','baharat',1),(34,'Tarçın','baharat',0),(35,'Karanfil','baharat',0),(36,'Zencefil','baharat',0),(37,'Safran','baharat',0),(38,'Limon','meyve',0),(39,'Erik ekşisi','tatlandirici',1),(40,'Üzüm pekmezi','tatlandirici',1),(41,'Şeker','tatlandirici',0),(42,'Nişasta','diger',0),(43,'Ceviz içi','kuruyemis',1),(44,'Yufka','tahil',1),(45,'Kadayıf ekmeği','tahil',1),(46,'Tel kadayıf','tahil',1),(47,'Yumurta','diger',1),(48,'Maya','diger',0),(49,'Salça','sebze',1),(50,'Tarhana','tahil',1),(51,'Menengiç','kuruyemis',1),(52,'Su','diger',1),(53,'Kiraz','meyve',1),(54,'Elma','meyve',1),(55,'Kavun','meyve',1);
/*!40000 ALTER TABLE `malzeme` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nufus_yillik`
--

DROP TABLE IF EXISTS `nufus_yillik`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nufus_yillik` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `yil` smallint unsigned NOT NULL,
  `toplam` int unsigned NOT NULL,
  `erkek` int unsigned DEFAULT NULL,
  `kadin` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_yil` (`yil`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Konya il geneli yıllık nüfus (yaklaşık değerler)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nufus_yillik`
--

LOCK TABLES `nufus_yillik` WRITE;
/*!40000 ALTER TABLE `nufus_yillik` DISABLE KEYS */;
INSERT INTO `nufus_yillik` VALUES (1,1990,1750000,880000,870000),(2,2000,2192000,1100000,1092000),(3,2007,1959000,981000,978000),(4,2010,2013000,1008000,1005000),(5,2015,2130000,1067000,1063000),(6,2018,2205000,1105000,1100000),(7,2020,2277000,1141000,1136000),(8,2022,2296000,1150000,1146000),(9,2023,2320000,1162000,1158000);
/*!40000 ALTER TABLE `nufus_yillik` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restoran`
--

DROP TABLE IF EXISTS `restoran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restoran` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ad` varchar(160) COLLATE utf8mb4_turkish_ci NOT NULL,
  `ilce_id` smallint unsigned DEFAULT NULL,
  `mutfak_turu` varchar(80) COLLATE utf8mb4_turkish_ci DEFAULT NULL COMMENT 'Yöresel, kebap, esnaf lokantası, tatlıcı vb.',
  `meshur_yemek` varchar(160) COLLATE utf8mb4_turkish_ci DEFAULT NULL COMMENT 'Mekânın imza/öne çıkan yemeği',
  `kurulus_yili` smallint DEFAULT NULL,
  `fiyat_araligi` enum('ekonomik','orta','yuksek') COLLATE utf8mb4_turkish_ci DEFAULT 'orta',
  `puan` tinyint DEFAULT '5' COMMENT 'Genel bilinirlik/itibar 1-10',
  `adres_tarif` varchar(255) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`),
  KEY `ilce_id` (`ilce_id`),
  CONSTRAINT `restoran_ibfk_1` FOREIGN KEY (`ilce_id`) REFERENCES `ilce` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Konya''nın bilinen restoran ve esnaf lokantaları';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restoran`
--

LOCK TABLES `restoran` WRITE;
/*!40000 ALTER TABLE `restoran` DISABLE KEYS */;
INSERT INTO `restoran` VALUES (1,'Lokmahane',3,'Yöresel / ev yemekleri','Bamya çorbası, tirit, sac arası',NULL,'orta',9,'Aziziye Mah. Mengüç Cad. No:49 Karatay','Adı Mevlana\'nın \"bir lokma bir hırka\" sözünden gelir. Geleneksel Konya ev yemekleri, et ve hamur işleri sunar; içi sadece kaymaklı sac arası tatlısıyla ünlü. Meram\'da Lokmahane Çarşı adlı ikinci şubesi vardır.'),(2,'Köfteci Sofu',1,'Köfte / esnaf lokantası','Kuzu kıyma köfte',1952,'ekonomik',8,'Horozluhan Mah. Hizarcı Sok. No:131 Selçuklu','Sadece kuzu kıymasından yapılan köftesiyle ün salmış esnaf lokantası. 1952\'den beri aynı aile işletiyor, şu an üçüncü nesil. Turşu, sumaklı soğan ve ezmeyle servis edilir.'),(3,'Tarihi Mithat Tirit',3,'Yöresel / tirit','Tirit',1988,'orta',8,'Aziziye Mah. Aziziye Cad. Yusufağa Sok. No:21 Karatay','Konya\'da tirit denince akla gelen ilk mekânlardan. Bayat pide tereyağında çevrilip güvece dizilir, yoğurt ve ızgara kuzu etiyle fırınlanır.'),(4,'Kabakçı Ali Lokantası',1,'Yöresel / tirit','Tirit',NULL,'ekonomik',7,'Devri Cedid Mah. Müneccimbaşı Sok. No:18/A Selçuklu','Şehrin en eski mekânlarından. Menüsünde yalnızca tirit var; sipariş üzerine taze hazırlanır, üzerindeki şiş köfteler önünüzde pişer.'),(5,'Cemo Etliekmek',1,'Etli ekmek','Etli ekmek',1985,'orta',9,'Selçuklu Belediyesi Yanı, Turkuaz İş Merkezi Selçuklu','1985\'ten beri hizmet veren, etli ekmeğin en bilinen adreslerinden. Bıçakarası ve tiritleri de sevilir; sac arası ve höşmerimle tatlanır. Üç şubesi var.'),(6,'Seranade Etli Ekmek',1,'Etli ekmek','Etli ekmek',NULL,'orta',8,'Musalla Bağları, Elmalı Cad. No:254 Horozluhan OSB Selçuklu','Organize sanayi bölgesinde; etli ekmeği için öğle ve cumartesi Konyalıların sıraya girdiği bir mekân. Pazar kapalı.'),(7,'Hasan Şendağlı Yağ Somunu',3,'Fırın / yağ somunu','Yağ somunu',NULL,'ekonomik',8,'Melike Hatun Çarşısı (Kadınlar Pazarı) No:1/Y Karatay','Kadınlar Pazarı\'nda kapalı pide türü yağ somununun adresi. Konya küflü peyniri, tulum, çeçil ve kaşarla; pastırma-kavurmalı çeşidiyle ünlü.'),(8,'Hacı Şükrü Fırın Kebap',1,'Fırın kebabı','Fırın kebabı',1907,'orta',9,'Ferhuniye Mah. Müneccimbaşı Sok. No:20 Selçuklu','1907\'den beri fırın kebabının değişmeyen adresi. Konya-Karaman kuzularının ön kol ve kaburgası, baharatsız, kendi yağında 5-7 saat meşe odunlu taş fırında pişer. Meram\'da şubesi var.'),(9,'Ehil Kebap',1,'Fırın kebabı','Fırın kebabı, boyun kebabı',1934,'orta',8,'Yazır Mah. Dr. Halil Ürün Cad. Mustaş Sitesi No:8 Selçuklu','1934\'ten beri aile işletmesi. Bakır kazanlarda, sadece kaya tuzuyla kendi yağında pişen fırın kebabı; boyun kebabı da öne çıkar. Birden fazla şubesi var.'),(10,'Gazyağcı Furun Kebabı',2,'Fırın kebabı','Fırın kebabı',1891,'orta',8,'Aşkan Mah. Yeni Meram Cad. No:222/A Meram','Konya\'nın en eski işletmelerinden, 1891\'den beri. Fırın kebabının yanı sıra bamya/kebap çorbası, kuzu şiş, bıçakarası, boyun kebabı ve dondurmalı sac arası sunar.'),(11,'Kebapçı Dedeler',2,'Fırın kebabı','Fırın kebabı',1929,'orta',8,'Ahi Baba Sok. No:20 Meram','1929\'dan beri müdavimi olan, fırın kebabıyla haklı ün kazanmış lokanta. Karatay, Selçuklu ve Meram\'da birden çok şubesi bulunur.');
/*!40000 ALTER TABLE `restoran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sahsiyet`
--

DROP TABLE IF EXISTS `sahsiyet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sahsiyet` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(120) COLLATE utf8mb4_turkish_ci NOT NULL,
  `lakap` varchar(120) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `dogum_yili` smallint DEFAULT NULL,
  `olum_yili` smallint DEFAULT NULL,
  `alan` enum('tasavvuf','edebiyat','bilim','siyaset','din','sanat','spor','mimari','halk_kulturu') COLLATE utf8mb4_turkish_ci NOT NULL,
  `ilce_id` smallint unsigned DEFAULT NULL COMMENT 'Konya ile bağlantılı olduğu ilçe',
  `konya_baglantisi` varchar(255) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  `dogrulandi` tinyint(1) DEFAULT '0' COMMENT 'Kayıt güvenilir bir kaynaktan teyit edildi mi',
  PRIMARY KEY (`id`),
  KEY `ilce_id` (`ilce_id`),
  CONSTRAINT `sahsiyet_ibfk_1` FOREIGN KEY (`ilce_id`) REFERENCES `ilce` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Konya ile özdeşleşmiş tarihi ve güncel şahsiyetler';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sahsiyet`
--

LOCK TABLES `sahsiyet` WRITE;
/*!40000 ALTER TABLE `sahsiyet` DISABLE KEYS */;
INSERT INTO `sahsiyet` VALUES (1,'Mevlânâ Celâleddîn-i Rûmî','Hüdâvendigâr',1207,1273,'tasavvuf',3,'Hayatının büyük bölümünü Konya\'da geçirdi ve burada vefat etti.','Mesnevî\'nin yazarı, Mevlevîliğin ilham kaynağı büyük mutasavvıf ve şair. Belh\'te doğup Konya\'ya yerleşmiştir.',1),(2,'Şems-i Tebrîzî',NULL,1185,1247,'tasavvuf',3,'Konya\'da Mevlânâ ile buluştu.','Mevlânâ\'nın hayatını dönüştüren mürşit; Makâlât adlı eseriyle bilinir.',1),(3,'Sadreddin Konevî',NULL,1210,1274,'tasavvuf',2,'Konya\'da doğdu, yaşadı ve vefat etti.','İbn Arabî\'nin manevi mirasçısı; vahdet-i vücûd düşüncesini sistemleştiren filozof-mutasavvıf.',1),(4,'Sultan Veled',NULL,1226,1312,'tasavvuf',3,'Konya\'da yaşadı ve Mevlevîliği kurumsallaştırdı.','Mevlânâ\'nın oğlu; Mevlevî tarikatını teşkilatlandıran isim.',1),(5,'Ahmed Eflâkî',NULL,1286,1360,'edebiyat',3,'Konya\'da Mevlevî çevresinde yetişti.','Menâkıbü\'l-Ârifîn adlı eseriyle Mevlânâ ve çevresinin hayatını kayda geçirdi.',1),(6,'Nasreddin Hoca',NULL,1208,1284,'halk_kulturu',5,'Akşehir\'de yaşadı ve türbesi buradadır.','Türk mizah geleneğinin en bilinen figürü; fıkraları dünya çapında tanınır.',1),(7,'I. Alâeddin Keykubad',NULL,1188,1237,'siyaset',3,'Anadolu Selçuklu Devleti\'ni Konya merkezli yönetti.','Selçuklu\'nun en parlak dönemini yaşatan sultan; Kubad Abad Sarayı ve pek çok külliye onun döneminde yapıldı.',1),(8,'Sultan I. Mesud',NULL,1116,1155,'siyaset',3,'Konya\'yı Selçuklu başkenti hâline getirdi.','Konya\'nın başkent kimliğini pekiştiren Selçuklu sultanı.',1),(9,'Sahip Ata Fahreddin Ali',NULL,NULL,1285,'siyaset',2,'Konya\'da pek çok külliye yaptırdı.','Selçuklu veziri ve büyük bir hayır sahibi; İnce Minareli Medrese ve Sahip Ata Külliyesi\'nin banisi.',1),(10,'Keluk bin Abdullah',NULL,NULL,NULL,'mimari',3,'Konya\'daki başyapıtların mimarı.','Selçuklu taş işçiliğinin ustası; İnce Minareli Medrese ve Sahip Ata Külliyesi\'nin mimarı olarak bilinir.',1),(11,'Ateşbaz Veli',NULL,NULL,1285,'halk_kulturu',2,'Mevlevî dergâhının aşçıbaşısıydı.','Mevlevî mutfak kültürünün simge ismi; türbesi Meram\'dadır.',1),(12,'Ali Ulvi Kurucu',NULL,1922,2002,'edebiyat',3,'Konya\'da doğdu.','Şair ve din âlimi; naat ve mersiyeleriyle tanınır.',1),(13,'Feyzi Halıcı',NULL,1924,2017,'edebiyat',3,'Konya\'da doğdu ve şehrin kültür hayatına katkı sundu.','Şair, yazar ve siyasetçi; Konya\'da düzenlenen kültür etkinliklerinin öncülerinden.',1),(14,'Bahâeddin Veled','Sultânü\'l-Ulemâ',1151,1231,'din',3,'Ailesiyle Konya\'ya yerleşti.','Mevlânâ\'nın babası; âlim ve mutasavvıf.',1),(15,'Eşrefoğlu Süleyman Bey',NULL,NULL,1302,'siyaset',6,'Beyşehir\'i beyliğinin merkezi yaptı.','Eşrefoğulları Beyliği\'nin kurucusu; Eşrefoğlu Camii\'nin banisi.',1),(16,'II. Kılıçarslan',NULL,NULL,1192,'siyaset',3,'Konya\'yı başkent yapan Selçuklu sultanlarından','Anadolu Selçuklu Devleti\'ni Miryokefalon Savaşı sonrası güçlendiren sultan. Konya\'daki Alâeddin Tepesi\'nde bulunan türbe onun adıyla anılır.',1),(17,'Karamanoğlu Mehmed Bey',NULL,NULL,1280,'siyaset',3,'1277\'de Konya\'yı ele geçirdi','Türkçenin resmî dil olarak kullanılmasına dair fermanıyla bilinir. Konya\'yı Selçuklulardan alarak Karamanoğulları\'nın gücünü göstermiştir.',1),(18,'Muhyiddin İbn Arabî',NULL,1165,1240,'tasavvuf',3,'Konya\'da uzun süre bulundu','Endülüs doğumlu büyük mutasavvıf. Konya\'da bulunduğu dönemde Sadreddin Konevî\'nin manevi terbiyesiyle ilgilenmiş, düşüncesi Konya çevresinde derin iz bırakmıştır.',1),(19,'Seyyid Harun Veli',NULL,NULL,1320,'tasavvuf',8,'Seydişehir\'in kurucusu','Seydişehir\'i kuran ve ilçeye adını veren mutasavvıf. Türbesi ilçenin merkezindedir ve yoğun ziyaret alır.',1),(20,'Seyyid Mahmud Hayrani',NULL,NULL,1268,'tasavvuf',5,'Akşehir\'de medfun','Akşehir çevresinde etkili olmuş mutasavvıf. Ahşap sandukası dönemin ağaç işçiliğinin başyapıtlarındandır.',1),(21,'Ulu Arif Çelebi',NULL,1272,1320,'tasavvuf',3,'Mevlevîliği Anadolu\'ya yaydı','Mevlânâ\'nın torunu. Mevlevîliğin bir tarikat olarak kurumsallaşmasında ve Anadolu geneline yayılmasında belirleyici rol oynamıştır.',1),(22,'Hoca Dehhânî',NULL,NULL,NULL,'edebiyat',3,'Selçuklu sarayında şair','Anadolu\'da Türkçe divan şiirinin ilk temsilcilerinden sayılır. Konya\'daki Selçuklu sarayı çevresinde eser vermiştir.',1),(23,'Kaluyan el-Konevî',NULL,NULL,NULL,'mimari',3,'Selçuklu dönemi Konyalı mimar','13. yüzyıl Selçuklu yapılarında adı geçen mimar. Dönemin taş işçiliğinin ustalarındandır.',1),(24,'İbrahim Hakkı Konyalı',NULL,1896,1984,'bilim',3,'Konya tarihi ve kitabeleri üzerine çalıştı','Şehir tarihçisi ve epigrafi uzmanı. Konya\'nın tarihi yapıları ve kitabeleri üzerine yaptığı derlemeler, bugün hâlâ başvurulan temel kaynaklardandır.',1),(25,'Mehmet Önder',NULL,1926,2004,'bilim',3,'Mevlâna Müzesi müdürlüğü yaptı','Müzeci ve kültür tarihçisi. Mevlâna Müzesi\'nin düzenlenmesi ve Konya\'nın kültürel mirasının tanıtılmasında emeği geçmiştir.',1);
/*!40000 ALTER TABLE `sahsiyet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sahsiyet_eser`
--

DROP TABLE IF EXISTS `sahsiyet_eser`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sahsiyet_eser` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `sahsiyet_id` int unsigned NOT NULL,
  `eser_adi` varchar(180) COLLATE utf8mb4_turkish_ci NOT NULL,
  `tur` enum('kitap','mesnevi','divan','risale','beste','mimari','diger') COLLATE utf8mb4_turkish_ci DEFAULT 'kitap',
  `yil` smallint DEFAULT NULL,
  `dil` varchar(40) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`),
  KEY `sahsiyet_id` (`sahsiyet_id`),
  CONSTRAINT `sahsiyet_eser_ibfk_1` FOREIGN KEY (`sahsiyet_id`) REFERENCES `sahsiyet` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sahsiyet_eser`
--

LOCK TABLES `sahsiyet_eser` WRITE;
/*!40000 ALTER TABLE `sahsiyet_eser` DISABLE KEYS */;
INSERT INTO `sahsiyet_eser` VALUES (1,1,'Mesnevî-i Mânevî','mesnevi',1273,'Farsça','Altı ciltten oluşan, yaklaşık 25 bin beyitlik didaktik tasavvuf klasiği.'),(2,1,'Dîvân-ı Kebîr','divan',NULL,'Farsça','Mevlânâ\'nın gazel ve rubailerini toplayan büyük divan.'),(3,1,'Fîhi Mâ Fîh','kitap',NULL,'Farsça','Sohbetlerinin derlendiği mensur eser.'),(4,1,'Mecâlis-i Seb\'a','kitap',NULL,'Farsça','Yedi vaazının derlemesi.'),(5,1,'Mektûbât','kitap',NULL,'Farsça','Dönemin devlet adamlarına ve dostlarına yazdığı mektuplar.'),(6,2,'Makâlât','kitap',NULL,'Farsça','Şems\'in sohbetlerinden derlenen eser.'),(7,3,'Miftâhu\'l-Gayb','kitap',NULL,'Arapça','Tasavvuf metafiziğinin temel metinlerinden.'),(8,3,'Fusûsu\'l-Hikem Şerhi','kitap',NULL,'Arapça','İbn Arabî\'nin eserine yazdığı klasik şerh.'),(9,4,'İbtidânâme','mesnevi',NULL,'Farsça','Mevlevîliğin doğuşunu anlatan mesnevi.'),(10,4,'Rebabnâme','mesnevi',NULL,'Farsça','Rebap metaforu üzerinden tasavvufu anlatan eser.'),(11,5,'Menâkıbü\'l-Ârifîn','kitap',1353,'Farsça','Mevlânâ ve çevresine dair en önemli kaynak eser.'),(12,9,'İnce Minareli Medrese','mimari',1264,NULL,'Sahip Ata\'nın yaptırdığı medrese.'),(13,15,'Eşrefoğlu Camii','mimari',1299,NULL,'Ahşap direkli cami mimarisinin başyapıtı.');
/*!40000 ALTER TABLE `sahsiyet_eser` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sanayi_marka`
--

DROP TABLE IF EXISTS `sanayi_marka`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sanayi_marka` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(150) COLLATE utf8mb4_turkish_ci NOT NULL,
  `sektor` enum('gida','otomotiv_yan_sanayi','tarim_makinalari','makine','doküman_kagit','ayakkabi','maden','enerji','savunma','kimya','mobilya') COLLATE utf8mb4_turkish_ci NOT NULL,
  `ilce_id` smallint unsigned DEFAULT NULL,
  `kurulus_yili` smallint unsigned DEFAULT NULL,
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`),
  KEY `ilce_id` (`ilce_id`),
  CONSTRAINT `sanayi_marka_ibfk_1` FOREIGN KEY (`ilce_id`) REFERENCES `ilce` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Konya kaynaklı öne çıkan sanayi kuruluşları ve markalar';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sanayi_marka`
--

LOCK TABLES `sanayi_marka` WRITE;
/*!40000 ALTER TABLE `sanayi_marka` DISABLE KEYS */;
INSERT INTO `sanayi_marka` VALUES (1,'Konya Şeker (Pankobirlik)','gida',7,1953,'Çumra merkezli entegre şeker üretim tesisi. Şeker pancarından şeker, küspe ve yan ürünler üretir; bölgedeki hayvancılığı da besleyen bir zincirin merkezindedir.'),(2,'Anadolu Birlik Holding','gida',1,NULL,'Pankobirlik çatısı altında gıda, süt ürünleri ve tarım alanında faaliyet gösteren yapı.'),(3,'Torku','gida',7,2010,'Konya Şeker\'in perakende gıda markası; çikolata, süt ürünleri, et ürünleri ve unlu mamullerle ulusal ölçekte tanınır.'),(4,'Konya Organize Sanayi Bölgesi','makine',1,1976,'Türkiye\'nin en büyük OSB\'lerinden biri. Otomotiv yan sanayi, makine imalatı, döküm ve gıda işletmelerini barındırır.'),(5,'Konya İkinci OSB','makine',1,NULL,'Genişleyen sanayi talebini karşılamak üzere kurulan ikinci organize sanayi alanı.'),(6,'Otomotiv yan sanayi kümesi','otomotiv_yan_sanayi',1,NULL,'Konya, yedek parça ve otomotiv komponentleri üretiminde Türkiye\'nin sayılı merkezlerindendir; ihracatın önemli bir kısmını bu sektör oluşturur.'),(7,'Tarım makinaları kümesi','tarim_makinalari',1,NULL,'Pulluk, mibzer, römork, sulama ekipmanları ve hasat makinaları üretiminde ülke genelinde belirleyici bir üretim merkezi.'),(8,'Döküm ve talaşlı imalat kümesi','makine',1,NULL,'OSB içinde yoğunlaşan döküm atölyeleri, makine parkı imalatının altyapısını oluşturur.'),(9,'Seydişehir Alüminyum Tesisleri','maden',8,1973,'Türkiye\'nin ilk entegre alüminyum tesisi. Boksit işleme, alümina ve alüminyum üretimiyle ilçenin ekonomik kimliğini belirlemiştir.'),(10,'Ereğli sanayi bölgesi','gida',4,NULL,'Gıda işleme, un ve yem sanayiinin yoğunlaştığı ikincil sanayi merkezi.'),(11,'Ayakkabı ve saraciye kümesi','ayakkabi',3,NULL,'Karatay ve çevresinde geleneksel ayakkabıcılık zanaatından gelen küçük ölçekli üretim ağı.'),(12,'Savunma sanayi tedarikçileri','savunma',1,NULL,'Makine ve döküm altyapısını kullanarak savunma sanayiine parça tedarik eden firmalar son yıllarda artmıştır.'),(13,'Güneş enerjisi santralleri','enerji',10,NULL,'Karapınar Yenilenebilir Enerji Kaynak Alanı (YEKA), Türkiye\'nin en büyük güneş enerjisi yatırımlarından biridir; yüksek ışınım değerleri bölgeyi elverişli kılar.'),(14,'Rüzgâr enerjisi yatırımları','enerji',12,NULL,'Cihanbeyli ve çevresindeki açık düzlüklerde rüzgâr santralleri kurulmuştur.'),(15,'Mobilya ve ahşap işleme','mobilya',1,NULL,'İç pazara yönelik orta ölçekli mobilya üretimi.'),(16,'Kâğıt ve ambalaj üretimi','doküman_kagit',1,NULL,'Gıda sanayiine ambalaj tedarik eden tesisler.');
/*!40000 ALTER TABLE `sanayi_marka` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sehir_mesafe`
--

DROP TABLE IF EXISTS `sehir_mesafe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sehir_mesafe` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `sehir` varchar(60) COLLATE utf8mb4_turkish_ci NOT NULL,
  `karayolu_km` smallint unsigned DEFAULT NULL,
  `yht_sure_dk` smallint unsigned DEFAULT NULL COMMENT 'Yüksek hızlı tren süresi (varsa)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `sehir` (`sehir`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Konya merkezinden diğer illere mesafe';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sehir_mesafe`
--

LOCK TABLES `sehir_mesafe` WRITE;
/*!40000 ALTER TABLE `sehir_mesafe` DISABLE KEYS */;
INSERT INTO `sehir_mesafe` VALUES (1,'Ankara',258,105),(2,'İstanbul',663,285),(3,'İzmir',560,NULL),(4,'Antalya',305,NULL),(5,'Adana',350,NULL),(6,'Mersin',345,NULL),(7,'Karaman',110,45),(8,'Aksaray',150,NULL),(9,'Isparta',260,NULL),(10,'Afyonkarahisar',225,NULL),(11,'Eskişehir',420,180),(12,'Kayseri',300,NULL),(13,'Nevşehir',225,NULL),(14,'Niğde',230,NULL),(15,'Bursa',540,NULL),(16,'Denizli',430,NULL),(17,'Kütahya',350,NULL),(18,'Gaziantep',600,NULL),(19,'Samsun',720,NULL),(20,'Trabzon',990,NULL),(21,'Diyarbakır',900,NULL),(22,'Van',1200,NULL),(23,'Edirne',890,NULL),(24,'Zonguldak',540,NULL);
/*!40000 ALTER TABLE `sehir_mesafe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `spor_kulubu`
--

DROP TABLE IF EXISTS `spor_kulubu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `spor_kulubu` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(120) COLLATE utf8mb4_turkish_ci NOT NULL,
  `brans` varchar(60) COLLATE utf8mb4_turkish_ci NOT NULL,
  `kurulus_yili` smallint unsigned DEFAULT NULL,
  `stat_salon` varchar(120) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `kapasite` int unsigned DEFAULT NULL,
  `renkler` varchar(60) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `basari` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `spor_kulubu`
--

LOCK TABLES `spor_kulubu` WRITE;
/*!40000 ALTER TABLE `spor_kulubu` DISABLE KEYS */;
INSERT INTO `spor_kulubu` VALUES (1,'Konyaspor','Futbol',1922,'Konya Büyükşehir Belediye Stadyumu',42000,'Yeşil-Beyaz','2016-17 sezonunda Türkiye Kupası şampiyonluğu ve ardından TFF Süper Kupa; UEFA Avrupa Ligi grup aşamasına katılım. Şehirle güçlü bir kimlik bağı vardır.'),(2,'Konya Anadolu Selçukspor','Futbol',1978,'Konya Atatürk Stadyumu',22000,'Yeşil-Siyah','Konyaspor\'un altyapısıyla ilişkili kulüp; alt liglerde mücadele eder.'),(3,'1922 Konyaspor','Futbol',1922,'Konya Atatürk Stadyumu',22000,'Yeşil-Beyaz','Şehrin köklü kulüp geleneğini temsil eden yapılardan biri.'),(4,'Ereğli Belediyespor','Futbol',NULL,'Ereğli İlçe Stadyumu',5000,'Mavi-Beyaz','Bölgesel amatör ve profesyonel alt liglerde mücadele etmiştir.'),(5,'Konya Büyükşehir Belediyespor','Atletizm',NULL,'Konya Atletizm Salonu',NULL,'Yeşil-Beyaz','Atletizm, güreş ve okçuluk gibi bireysel branşlarda millî sporcu yetiştirmiştir.'),(6,'Selçuk Üniversitesi Spor Kulübü','Voleybol',NULL,'Selçuk Üniversitesi Spor Salonu',3000,'Lacivert-Beyaz','Üniversite sporlarında ve alt liglerde faaliyet göstermiştir.'),(7,'Konya Basketbol','Basketbol',NULL,'Selçuklu Belediyesi Spor Salonu',3000,'Yeşil-Beyaz','Bölgesel basketbol liglerinde temsil.'),(8,'Konya Hentbol Kulübü','Hentbol',NULL,'Konya Spor Salonu',2000,'Yeşil-Beyaz','Hentbolde şehrin başlıca temsilcisi.');
/*!40000 ALTER TABLE `spor_kulubu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tarif_adim`
--

DROP TABLE IF EXISTS `tarif_adim`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tarif_adim` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `yemek_id` int unsigned NOT NULL,
  `sira` tinyint unsigned NOT NULL,
  `adim` text COLLATE utf8mb4_turkish_ci NOT NULL,
  `sure_dk` smallint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_yemek_sira` (`yemek_id`,`sira`),
  CONSTRAINT `tarif_adim_ibfk_1` FOREIGN KEY (`yemek_id`) REFERENCES `yemek` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Adım adım tarifler';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tarif_adim`
--

LOCK TABLES `tarif_adim` WRITE;
/*!40000 ALTER TABLE `tarif_adim` DISABLE KEYS */;
INSERT INTO `tarif_adim` VALUES (1,1,1,'Un, maya, tuz ve ılık su ile orta sertlikte bir hamur yoğrulur; üzeri örtülerek mayalanmaya bırakılır.',60),(2,1,2,'Soğan, domates ve biber çok ince doğranır; kıyma, tuz ve baharatla iyice yoğrulur. Harcın suyunu salması için 15 dakika bekletilir.',20),(3,1,3,'Mayalanan hamur bezelere ayrılır ve oklava ile uzun, ince bir şerit hâlinde açılır.',10),(4,1,4,'Hazırlanan harç hamurun üzerine ince bir tabaka hâlinde yayılır; kenarlar hafifçe kıvrılır.',5),(5,1,5,'Odun ateşiyle ısıtılmış taş fırında yaklaşık 300 °C\'de pişirilir. Kenarları kızarınca çıkarılır.',12),(6,1,6,'Dilimlenerek sıcak servis edilir; yanında ayran ve yeşillik sunulur.',NULL),(7,2,1,'Kuzu kol ve kaburgası büyük parçalar hâlinde ayrılır, sadece tuzlanır.',10),(8,2,2,'Etler fırın tepsisine yağlı yüzü üste gelecek şekilde dizilir; su veya baharat eklenmez.',5),(9,2,3,'Taş fırında düşük ısıda 4-5 saat, eti kemiğinden ayrılacak kıvama gelene kadar pişirilir.',300),(10,2,4,'Biriken yağın bir kısmı alınır; et parçalanarak yağlı somun ve soğan ile servis edilir.',5),(11,3,1,'Kuru bamyalar ılık suda kısa süre bekletilip yıkanır ve süzülür.',10),(12,3,2,'Kuşbaşı kuzu eti tencerede yağda kavrulur, soğan eklenip pembeleşene kadar çevrilir.',15),(13,3,3,'Salça ilave edilip kavrulur, sıcak su eklenerek et yumuşayana kadar pişirilir.',45),(14,3,4,'Bamyalar tencereye eklenir; şekli bozulmasın diye karıştırılmadan 15 dakika daha pişirilir.',15),(15,3,5,'Ocaktan almadan önce limon suyu eklenir ve sıcak servis edilir.',2),(16,4,1,'Tavuk haşlanır, suyu süzülür ve etleri didiklenir.',60),(17,4,2,'Ayrı bir tencerede un ve salça yağda kavrulur, tavuk suyu azar azar eklenerek çorba kıvamına getirilir.',20),(18,4,3,'Pul biber ve tuz eklenip çorba kaynatılır; didiklenmiş tavuk ilave edilir.',10),(19,4,4,'Hamur için un, nişasta ve su kaynatılarak koyu bir muhallebi kıvamı elde edilir; tepsiye dökülüp soğutulur.',30),(20,4,5,'Soğuyan hamur kaşıkla kesilir, sıcak çorbaya batırılarak çiğnenmeden yutulur.',NULL),(21,5,1,'Kuzu eti tuzlu suda yumuşayana kadar haşlanır; suyu ayrılır.',120),(22,5,2,'Kurutulmuş yufka ekmekler elle ufalanarak geniş bir tepsiye yayılır.',5),(23,5,3,'Sıcak et suyu ekmeklerin üzerine gezdirilerek yumuşaması sağlanır.',5),(24,5,4,'Haşlanan etler üzerine dizilir, kızdırılmış tereyağı gezdirilerek servis edilir.',5);
/*!40000 ALTER TABLE `tarif_adim` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tarim_uretim`
--

DROP TABLE IF EXISTS `tarim_uretim`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tarim_uretim` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `urun_id` int unsigned NOT NULL,
  `yil` smallint unsigned NOT NULL,
  `uretim_ton` decimal(12,2) DEFAULT NULL,
  `ekilen_alan_dekar` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_urun_yil` (`urun_id`,`yil`),
  CONSTRAINT `tarim_uretim_ibfk_1` FOREIGN KEY (`urun_id`) REFERENCES `tarim_urun` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Yıllık tarımsal üretim (yaklaşık değerler)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tarim_uretim`
--

LOCK TABLES `tarim_uretim` WRITE;
/*!40000 ALTER TABLE `tarim_uretim` DISABLE KEYS */;
INSERT INTO `tarim_uretim` VALUES (1,1,2020,2450000.00,6100000.00),(2,1,2021,2280000.00,6050000.00),(3,1,2022,2600000.00,6200000.00),(4,1,2023,2350000.00,5950000.00),(5,2,2022,1350000.00,3100000.00),(6,2,2023,1240000.00,3050000.00),(7,3,2022,3900000.00,1050000.00),(8,3,2023,4100000.00,1080000.00),(9,4,2022,780000.00,520000.00),(10,4,2023,860000.00,560000.00),(11,5,2022,215000.00,780000.00),(12,5,2023,240000.00,810000.00),(13,6,2023,72000.00,290000.00),(14,7,2023,58000.00,470000.00),(15,8,2023,420000.00,105000.00),(16,9,2023,520000.00,68000.00),(17,12,2023,68000.00,74000.00),(18,19,2023,1900000.00,1250000.00),(19,20,2023,4200000.00,880000.00),(20,23,2022,2100000.00,NULL),(21,23,2023,2250000.00,NULL),(22,25,2023,4200.00,NULL);
/*!40000 ALTER TABLE `tarim_uretim` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tarim_urun`
--

DROP TABLE IF EXISTS `tarim_urun`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tarim_urun` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(80) COLLATE utf8mb4_turkish_ci NOT NULL,
  `tur` enum('tahil','baklagil','sebze','meyve','endustriyel','yem_bitkisi','hayvansal') COLLATE utf8mb4_turkish_ci NOT NULL,
  `turkiye_siralamasi` tinyint unsigned DEFAULT NULL COMMENT 'Konya bu üründe Türkiye kaçıncı sırada',
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ad` (`ad`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tarim_urun`
--

LOCK TABLES `tarim_urun` WRITE;
/*!40000 ALTER TABLE `tarim_urun` DISABLE KEYS */;
INSERT INTO `tarim_urun` VALUES (1,'Buğday','tahil',1,'Konya, Türkiye buğday üretiminin lokomotifi; \"Türkiye\'nin tahıl ambarı\" nitelemesi büyük ölçüde buğdaydan gelir. Ova genelinde kuru ve sulu tarım birlikte yapılır.'),(2,'Arpa','tahil',1,'Yem sanayii ve hayvancılığın ana girdisi. Kuru tarım alanlarında buğdayla münavebeli ekilir.'),(3,'Şeker pancarı','endustriyel',1,'Çumra ve Ereğli çevresinde yoğun. Konya Şeker\'in hammaddesi; küspesi hayvancılığa girdi sağlar.'),(4,'Mısır','tahil',3,'Sulu tarımın yaygınlaşmasıyla artan bir ürün; silajlık mısır besicilik için kritik.'),(5,'Ayçiçeği','endustriyel',4,'Yağlık ayçiçeği üretimi özellikle Cihanbeyli ve Kulu hattında güçlüdür.'),(6,'Kuru fasulye','baklagil',2,'Özellikle Ereğli ve Çumra bölgesinde kaliteli kuru fasulye yetişir.'),(7,'Nohut','baklagil',3,'Kuru tarım alanlarında münavebe bitkisi olarak önemli.'),(8,'Patates','sebze',4,'Sulu tarım alanlarında; sanayi ve sofralık olarak değerlendirilir.'),(9,'Havuç','sebze',1,'Kaşınhanı (Meram) ve çevresi Türkiye havuç üretiminin merkezidir; yıkama-paketleme tesisleriyle bir küme oluşturmuştur.'),(10,'Elma','meyve',3,'Karaman sınırına yakın kesimler ve Beyşehir çevresinde modern bahçecilik yaygınlaşmıştır.'),(11,'Kiraz','meyve',6,'Akşehir ve Hüyük çevresinde bahçecilik gelişmiştir.'),(12,'Vişne','meyve',1,'Akşehir vişnesi coğrafi işaretlidir; meyve suyu sanayiine hammadde verir.'),(13,'Kayısı','meyve',7,'Hadim, Taşkent ve Bozkır\'ın vadi tabanlarında yerel çeşitler yetişir.'),(14,'Ceviz','meyve',5,'Toros yamaçlarındaki ilçelerde (Hadim, Taşkent, Bozkır) geleneksel olarak yetiştirilir.'),(15,'Badem','meyve',6,'Son yıllarda kapama bahçelerle üretim artmıştır.'),(16,'Üzüm','meyve',9,'Meram bağları tarihsel olarak ünlüdür; şehrin bağ kültürü buradan gelir.'),(17,'Kavun','sebze',3,'Kışlık kavun çeşitleriyle bilinir.'),(18,'Karpuz','sebze',5,'Sulu tarım alanlarında yaygın.'),(19,'Yonca','yem_bitkisi',1,'Büyükbaş hayvancılığın omurgası; yılda birkaç biçim alınır.'),(20,'Silajlık mısır','yem_bitkisi',1,'Süt sığırcılığının temel kaba yemi.'),(21,'Aspir','endustriyel',1,'Kurağa dayanıklı yağ bitkisi; su tasarrufu politikalarıyla teşvik edilir.'),(22,'Haşhaş','endustriyel',4,'Kontrollü ekim yapılan alanlarda üretilir.'),(23,'İnek sütü','hayvansal',1,'Konya süt sığırcılığında Türkiye\'nin önde gelen illerindendir; büyük ölçekli işletmeler yaygındır.'),(24,'Kırmızı et','hayvansal',1,'Besicilik ve mezbaha altyapısı güçlüdür; et sanayii ile entegre çalışır.'),(25,'Bal','hayvansal',8,'Toros kesiminde (Derebucak, Hadim, Taşkent) çam ve çiçek balı üretilir.'),(26,'Yumurta','hayvansal',5,'Ticari yumurta üretim tesisleri özellikle merkez ilçelerin çevresinde yoğunlaşır.');
/*!40000 ALTER TABLE `tarim_urun` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `turistik_yer`
--

DROP TABLE IF EXISTS `turistik_yer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `turistik_yer` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(150) COLLATE utf8mb4_turkish_ci NOT NULL,
  `ilce_id` smallint unsigned NOT NULL,
  `donem_id` smallint unsigned DEFAULT NULL,
  `tur` enum('muze','cami','turbe','medrese','kervansaray','han','kale','hoyuk','antik_kent','kilise','manastir','magara','sellale','tabiat_parki','park','kaplica','anit','koprulu','carsi') COLLATE utf8mb4_turkish_ci NOT NULL,
  `yapim_yili` smallint DEFAULT NULL COMMENT 'Negatif değer M.Ö.',
  `yaptiran` varchar(150) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `mimar` varchar(120) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `unesco_durumu` enum('listede','gecici_listede','yok') COLLATE utf8mb4_turkish_ci DEFAULT 'yok',
  `ziyarete_acik` tinyint(1) DEFAULT '1',
  `ucretli` tinyint(1) DEFAULT '0',
  `yillik_ziyaretci` int unsigned DEFAULT NULL,
  `enlem` decimal(9,6) DEFAULT NULL,
  `boylam` decimal(9,6) DEFAULT NULL,
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  `dogrulandi` tinyint(1) DEFAULT '0' COMMENT 'Kayıt güvenilir bir kaynaktan teyit edildi mi',
  PRIMARY KEY (`id`),
  KEY `ilce_id` (`ilce_id`),
  KEY `donem_id` (`donem_id`),
  CONSTRAINT `turistik_yer_ibfk_1` FOREIGN KEY (`ilce_id`) REFERENCES `ilce` (`id`),
  CONSTRAINT `turistik_yer_ibfk_2` FOREIGN KEY (`donem_id`) REFERENCES `donem` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Tarihi ve turistik yerler';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `turistik_yer`
--

LOCK TABLES `turistik_yer` WRITE;
/*!40000 ALTER TABLE `turistik_yer` DISABLE KEYS */;
INSERT INTO `turistik_yer` VALUES (1,'Mevlâna Müzesi (Mevlâna Dergâhı)',3,7,'muze',1274,'Sultan Veled ve Mevlevi çevresi',NULL,'gecici_listede',1,1,NULL,NULL,NULL,'Mevlâna Celâleddîn-i Rûmî\'nin türbesini barındıran, turkuaz kubbesiyle Konya\'nın simgesi hâline gelmiş müze. Türkiye\'nin en çok ziyaret edilen müzelerinden biridir.',1),(2,'Alâeddin Camii',3,7,'cami',1220,'I. Alâeddin Keykubad',NULL,'yok',1,0,NULL,NULL,NULL,'Alâeddin Tepesi üzerinde yer alan, Selçuklu sultanlarının türbelerini de barındıran ulu cami.',1),(3,'Karatay Medresesi (Çini Eserler Müzesi)',3,7,'medrese',1251,'Celâleddin Karatay',NULL,'yok',1,1,NULL,NULL,NULL,'Selçuklu çini sanatının başyapıtlarının sergilendiği medrese; kubbe içi yıldız çini süslemeleriyle ünlüdür.',1),(4,'İnce Minareli Medrese (Taş ve Ahşap Eserler Müzesi)',3,7,'medrese',1264,'Sahip Ata Fahreddin Ali','Keluk bin Abdullah','yok',1,1,NULL,NULL,NULL,'Taş işçiliğinin zirvesi sayılan taçkapısıyla tanınır; minaresi yıldırım sonucu kısalmıştır.',1),(5,'Sırçalı Medrese',3,7,'medrese',1242,'Bedreddin Muslih',NULL,'yok',1,0,NULL,NULL,NULL,'Mezar anıtları müzesi olarak da kullanılan Selçuklu medresesi.',1),(6,'Sahip Ata Külliyesi',2,7,'medrese',1258,'Sahip Ata Fahreddin Ali','Keluk bin Abdullah','yok',1,0,NULL,NULL,NULL,'Cami, türbe, hankah ve hamamdan oluşan Selçuklu külliyesi.',1),(7,'Şems-i Tebrîzî Türbesi ve Camii',3,8,'turbe',1510,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Mevlâna\'nın manevi yol arkadaşı Şems\'e atfedilen makam ve türbe.',1),(8,'Sadreddin Konevî Camii ve Türbesi',2,7,'turbe',1274,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Büyük mutasavvıf ve düşünür Sadreddin Konevî\'nin türbesi ve kütüphanesiyle bilinen külliye.',1),(9,'Aziziye Camii',3,9,'cami',1874,'Sultan Abdülaziz\'in annesi Pertevniyal Valide Sultan',NULL,'yok',1,0,NULL,NULL,NULL,'Barok etkili cephesi ve zarif minareleriyle Osmanlı geç dönem mimarisinin Konya\'daki örneği.',1),(10,'Kapu (Şerafettin) Camii çevresi ve Bedesten',3,9,'carsi',1658,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Tarihi çarşının merkezi; bakırcılar ve yemeniciler arastasıyla çevrilidir.',1),(11,'İplikçi Camii',3,7,'cami',1202,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Mevlâna\'nın ilk ders verdiği yer olarak bilinen erken Selçuklu camisi.',1),(12,'Konya Arkeoloji Müzesi',3,5,'muze',1962,NULL,NULL,'yok',1,1,NULL,NULL,NULL,'Çatalhöyük buluntuları ve Roma dönemi lahitleriyle öne çıkan müze.',1),(13,'Konya Etnografya Müzesi',3,10,'muze',1975,NULL,NULL,'yok',1,1,NULL,NULL,NULL,'Yöresel giysi, halı, kilim ve el sanatlarının sergilendiği müze.',1),(14,'Çatalhöyük Neolitik Kenti',7,1,'hoyuk',-7400,NULL,NULL,'listede',1,1,NULL,NULL,NULL,'2012\'de UNESCO Dünya Mirası Listesi\'ne alınan, yerleşik yaşamın ilk örneklerinden biri.',1),(15,'Eşrefoğlu Camii',6,8,'cami',1299,'Eşrefoğlu Süleyman Bey',NULL,'listede',1,0,NULL,NULL,NULL,'Ahşap direkli (hipostil) camilerin en görkemli örneği; 2023\'te UNESCO Dünya Mirası Listesi\'ne alınmıştır.',1),(16,'Kubad Abad Sarayı',6,7,'antik_kent',1236,'I. Alâeddin Keykubad',NULL,'yok',1,0,NULL,NULL,NULL,'Beyşehir Gölü kıyısında kurulan Selçuklu yazlık saray kompleksi; çinileri müzelerde sergilenmektedir.',1),(17,'Eflatunpınar Hitit Su Anıtı',6,3,'anit',-1250,NULL,NULL,'gecici_listede',1,0,NULL,NULL,NULL,'Kaynak suyu üzerine inşa edilmiş, tanrı ve tanrıça kabartmalarıyla bezeli Hitit anıtı.',1),(18,'İvriz Kaya Anıtı',4,4,'anit',-740,'Kral Warpalawas',NULL,'gecici_listede',1,0,NULL,NULL,NULL,'Tarım tanrısı Tarhunza\'nın kral ile birlikte betimlendiği Geç Hitit kaya kabartması.',1),(19,'Nasreddin Hoca Türbesi',5,8,'turbe',1284,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Dört yanı açık, tek kapısı kilitli türbesiyle Hoca\'nın mizahını yansıtan yapı.',1),(20,'Akşehir Taş Medrese',5,7,'medrese',1250,'Sahip Ata Fahreddin Ali',NULL,'yok',1,0,NULL,NULL,NULL,'Akşehir\'in Selçuklu dönemi eğitim yapısı.',1),(21,'Sille Aya Elenia Kilisesi',1,6,'kilise',327,'Azize Helena\'ya atfedilir',NULL,'yok',1,1,NULL,NULL,NULL,'Anadolu\'nun en eski kiliselerinden biri kabul edilen, restore edilmiş taş kilise.',1),(22,'Sille Tarihi Yerleşimi ve Kaya Kiliseleri',1,6,'kilise',NULL,NULL,NULL,'gecici_listede',1,0,NULL,NULL,NULL,'Taş evleri, mağara kiliseleri ve el sanatlarıyla korunmuş tarihi mahalle.',1),(23,'Kilistra Antik Kenti',2,6,'antik_kent',NULL,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Kayaya oyulmuş kiliseleri, şapelleri ve konutlarıyla erken Hristiyanlık dönemi yerleşimi.',1),(24,'Zazadin Han',1,7,'kervansaray',1236,'Sadeddin Köpek',NULL,'yok',1,0,NULL,NULL,NULL,'Konya-Aksaray kervan yolu üzerindeki büyük Selçuklu kervansarayı.',1),(25,'Horozlu Han',1,7,'kervansaray',1246,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Şehir girişinde yer alan, restore edilmiş Selçuklu hanı.',1),(26,'Kızılören Han',2,7,'kervansaray',1206,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Konya-Beyşehir yolu üzerindeki erken tarihli Selçuklu kervansarayı.',1),(27,'Obruk Han',20,7,'kervansaray',1250,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Obruk gölü kenarında konumlanan kervansaray.',1),(28,'Lala Mustafa Paşa Külliyesi',9,9,'han',1576,'Lala Mustafa Paşa','Mimar Sinan','yok',1,0,NULL,NULL,NULL,'Mimar Sinan\'ın Ilgın\'daki eseri; kervansaray, cami ve hamamdan oluşur.',1),(29,'Sultan II. Selim Camii',10,9,'cami',1563,'Sultan II. Selim','Mimar Sinan','yok',1,0,NULL,NULL,NULL,'Karapınar\'ın merkezinde yer alan Mimar Sinan eseri külliye.',1),(30,'Seyyid Harun Veli Camii ve Türbesi',8,8,'turbe',1320,'Seyyid Harun Veli',NULL,'yok',1,0,NULL,NULL,NULL,'Seydişehir\'in kurucusu kabul edilen velinin külliyesi.',1),(31,'Tınaztepe Mağarası',8,NULL,'magara',NULL,NULL,NULL,'yok',1,1,NULL,NULL,NULL,'Işıklandırılmış yürüyüş güzergâhı ve yeraltı gölleriyle ziyarete açık mağara.',1),(32,'Yerköprü Şelalesi',19,NULL,'sellale',NULL,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Göksu üzerinde traverten oluşumlu doğal şelale.',1),(33,'Meke Gölü',10,NULL,'tabiat_parki',NULL,NULL,NULL,'gecici_listede',1,0,NULL,NULL,NULL,'Volkanik krater gölü; tabiat anıtı statüsündedir.',1),(34,'Konya Bilim Merkezi',1,10,'muze',2014,'Konya Büyükşehir Belediyesi',NULL,'yok',1,1,NULL,NULL,NULL,'Türkiye\'nin ilk büyük ölçekli bilim merkezlerinden; interaktif sergiler ve planetaryum içerir.',1),(35,'Konya Tropikal Kelebek Bahçesi',1,10,'park',2015,'Konya Büyükşehir Belediyesi',NULL,'yok',1,1,NULL,NULL,NULL,'Yıl boyu tropikal iklimin korunduğu, canlı kelebeklerin sergilendiği bahçe.',1),(36,'Japon Parkı (Kyoto Parkı)',1,10,'park',2010,'Konya Büyükşehir Belediyesi',NULL,'yok',1,0,NULL,NULL,NULL,'Konya-Kyoto kardeş şehir ilişkisi kapsamında yapılan Japon bahçesi.',1),(37,'Alâeddin Tepesi',3,7,'park',NULL,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Şehrin en eski höyüğü üzerine kurulmuş, kent merkezindeki tarihî park.',1),(38,'Beyşehir Gölü Milli Parkı',6,NULL,'tabiat_parki',1993,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Göl adaları, sazlıklar ve tarihî kalıntıları kapsayan koruma alanı.',1),(39,'Ilgın Kaplıcaları',9,9,'kaplica',NULL,NULL,NULL,'yok',1,1,NULL,NULL,NULL,'Yüzyıllardır kullanılan, romatizmal rahatsızlıklara iyi geldiği bilinen termal tesis.',1),(40,'Çamlık Mağaraları',25,NULL,'magara',NULL,NULL,NULL,'yok',1,1,NULL,NULL,NULL,'Balatini ve Körükini\'nin de içinde olduğu mağara sistemi.',1),(41,'Beyhekim Mescidi',2,7,'cami',1260,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Selçuklu dönemi mahalle mescidi. Çini mihrabı sökülerek Berlin\'e götürülmüş, bugün Museum für Islamische Kunst koleksiyonundadır; yapının kendisi yerinde durmaktadır.',1),(42,'Hasbey Darülhuffazı',2,8,'medrese',1421,'Hasbey Hoca Cemaleddin',NULL,'yok',1,0,NULL,NULL,NULL,'Karamanoğulları döneminden kalan, hafızlık eğitimi için yapılmış küçük ölçekli yapı. Çini süslemeleriyle dikkat çeker.',1),(43,'Meram Köprüsü (Taş Köprü)',2,9,'koprulu',1640,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Meram deresi üzerindeki tarihi taş köprü; Meram bağlarına giden yol üzerindedir.',1),(44,'Tavus Baba Türbesi',2,7,'turbe',NULL,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Meram sırtlarında, şehre hâkim bir noktada yer alan ziyaret yeri. Halk arasında güçlü bir ziyaret geleneği vardır.',1),(45,'Sırçalı Mescit',3,7,'cami',1215,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Erken Selçuklu dönemi mescidi; adını çini (sırça) süslemelerinden alır.',1),(46,'Konya Mevlâna Kültür Merkezi',3,10,'anit',2004,'Konya Büyükşehir Belediyesi',NULL,'yok',1,0,NULL,NULL,NULL,'Şeb-i Arûs törenlerinin ve sema programlarının yapıldığı modern kültür yapısı. Mevlâna Müzesi\'nin hemen yakınındadır.',1),(47,'Ereğli Müzesi',4,10,'muze',1968,NULL,NULL,'yok',1,1,NULL,NULL,NULL,'İvriz ve çevresindeki höyüklerden çıkan Hitit ve Geç Hitit dönemi eserlerini barındırır. Bölgenin arkeolojik hafızasının toplandığı yerdir.',1),(48,'Akhüyük',4,2,'hoyuk',NULL,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Ereğli yakınlarında, Kalkolitik ve Tunç Çağı katmanları tespit edilmiş höyük yerleşimi.',1),(49,'Ereğli Ulu Camii',4,9,'cami',NULL,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'İlçe merkezindeki tarihi cami; Osmanlı döneminde şekillenmiş, sonraki dönemlerde onarım görmüştür.',0),(50,'Akşehir Ulu Camii',5,7,'cami',1213,'Ebu Said Yusuf bin Ebu Bekir',NULL,'yok',1,0,NULL,NULL,NULL,'Anadolu Selçuklu döneminin ahşap direkli camilerinden. Akşehir\'in en eski tarihli yapılarındandır.',1),(51,'Seyyid Mahmud Hayrani Türbesi',5,7,'turbe',1268,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Akşehir\'de medfun mutasavvıf Seyyid Mahmud Hayrani\'nin türbesi. Ahşap sandukası Türk ahşap işçiliğinin önemli örneklerindendir.',1),(52,'Akşehir Saat Kulesi',5,9,'anit',1900,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'II. Abdülhamid döneminde yapılan saat kulelerinden biri; ilçe merkezinin simgesidir.',1),(53,'Fasıllar Anıtı',6,3,'anit',-1300,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Fasıllar köyünde bulunan, yaklaşık 7 metre yüksekliğindeki devasa Hitit dönemi anıtı. Tamamlanamadan bırakıldığı düşünülür; bir kopyası Ankara\'da sergilenmektedir.',1),(54,'Beyşehir Su Kapağı (Regülatör)',6,9,'anit',1908,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Beyşehir Gölü\'nün Konya Ovası\'na su verişini düzenleyen tarihi su yapısı. Konya Ovası Sulama Projesi\'nin ilk büyük adımlarındandır.',1),(55,'Boncuklu Höyük',7,1,'hoyuk',-8300,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Çatalhöyük\'ten yaklaşık bin yıl daha eski Neolitik yerleşim. Ovada yerleşik hayata geçişin en erken izlerini taşır ve Çatalhöyük\'ün öncülü kabul edilir.',1),(56,'Alibeyhöyüğü',7,2,'hoyuk',NULL,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Çumra ovasında yer alan, Kalkolitik ve Tunç Çağı katmanları barındıran höyük.',0),(57,'Suberde (Görüklük Tepe) Yerleşimi',8,1,'hoyuk',-7500,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Suğla Gölü çevresinde kazılmış Neolitik yerleşim. Avcılık-toplayıcılıktan yerleşik hayata geçiş sürecine ışık tutar.',1),(58,'Seydişehir Tarihi Evleri',8,9,'anit',NULL,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'İlçe merkezinde korunmuş geleneksel Osmanlı dönemi konut dokusu; ahşap ve kerpiç malzemeyle inşa edilmiş sivil mimari örnekleri.',1),(59,'Raziye Hatun Hanı',13,7,'han',1223,'Raziye Hatun',NULL,'yok',1,0,NULL,NULL,NULL,'İlçeye adını veren Selçuklu dönemi kervansarayı. Bir kadın banî tarafından yaptırılmış olması nedeniyle yerleşim \"Kadınhanı\" adıyla anılmıştır.',1),(60,'Ladik (Laodikeia Katakekaumene) Antik Kenti',14,5,'antik_kent',NULL,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Sarayönü\'ne bağlı Ladik\'te yer alan Helenistik-Roma dönemi kenti. \"Yanmış Laodikeia\" anlamındaki adı, çevredeki volkanik araziden gelir.',1),(61,'Zengibar Kalesi (Isaura Antik Kenti)',15,5,'antik_kent',NULL,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Bozkır yakınlarındaki dağlık alanda kurulmuş antik Isaura kenti. Roma\'ya uzun süre direnen Isaurialıların merkezi olarak bilinir; sur, kaya mezarları ve yapı kalıntıları görülebilir.',1),(62,'Doğanhisar Kalesi',17,6,'kale',NULL,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'İlçeye adını veren, Sultan Dağları eteklerindeki kale kalıntısı. Bizans döneminde bölgeyi denetleyen savunma noktalarındandır.',0),(63,'Emirgazi Hitit Stelleri',21,3,'anit',-1200,NULL,NULL,'yok',1,0,NULL,NULL,NULL,'Emirgazi çevresinde bulunan, hiyeroglif yazıtlı Hitit dönemi sunak/stel grubu. Hitit İmparatorluk dönemine ait önemli yazılı belgelerdendir.',1),(64,'Körükini Mağarası',25,1,'magara',NULL,NULL,NULL,'yok',1,1,NULL,NULL,NULL,'Çamlık Mağaraları grubunun en bilinenlerinden; içinde yeraltı deresi akan aktif mağara sistemidir.',1),(65,'Balatini Mağarası',25,1,'magara',NULL,NULL,NULL,'yok',1,1,NULL,NULL,NULL,'Sarkıt ve dikitleriyle ünlü fosil mağara. Çamlık Mağaraları içindeki en kolay gezilebilen bölümlerdendir.',1);
/*!40000 ALTER TABLE `turistik_yer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ulasim`
--

DROP TABLE IF EXISTS `ulasim`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ulasim` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(150) COLLATE utf8mb4_turkish_ci NOT NULL,
  `tur` enum('havalimani','tren_gari','yht','otogar','tramvay','otoyol','karayolu') COLLATE utf8mb4_turkish_ci NOT NULL,
  `ilce_id` smallint unsigned DEFAULT NULL,
  `acilis_yili` smallint unsigned DEFAULT NULL,
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`),
  KEY `ilce_id` (`ilce_id`),
  CONSTRAINT `ulasim_ibfk_1` FOREIGN KEY (`ilce_id`) REFERENCES `ilce` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ulasim`
--

LOCK TABLES `ulasim` WRITE;
/*!40000 ALTER TABLE `ulasim` DISABLE KEYS */;
INSERT INTO `ulasim` VALUES (1,'Konya Havalimanı','havalimani',1,1959,'Şehir merkezinin kuzeydoğusunda yer alır; ağırlıklı olarak iç hat seferleri, dönemsel olarak dış hat ve hac-umre uçuşları yapılır.'),(2,'Konya Garı','tren_gari',1,1896,'Anadolu-Bağdat demiryolu hattıyla birlikte açılan tarihi gar. Bugün YHT ve konvansiyonel hatlara hizmet verir.'),(3,'Ankara–Konya YHT Hattı','yht',1,2011,'Yaklaşık 1 saat 45 dakikada Ankara bağlantısı sağlar; Konya\'nın ulaşım profilini kökten değiştirmiştir.'),(4,'İstanbul–Konya YHT Hattı','yht',1,2013,'Eskişehir üzerinden İstanbul bağlantısı; yaklaşık 4,5 saat sürer.'),(5,'Konya Şehirlerarası Otobüs Terminali','otogar',1,NULL,'Şehir merkezinin kuzeyinde; tramvay hattıyla merkeze bağlanır.'),(6,'Konya Tramvayı','tramvay',1,1992,'Türkiye\'nin ilk modern hafif raylı sistemlerinden biri. Alaaddin Tepesi–Kampüs ve Adliye hatlarıyla üniversite bölgesini merkeze bağlar.'),(7,'Alaaddin–Kampüs Tramvay Hattı','tramvay',1,1992,'Selçuk Üniversitesi kampüsünü şehir merkezine bağlayan ana hat; öğrenci ulaşımının belkemiğidir.'),(8,'Adliye Tramvay Hattı','tramvay',1,2015,'Merkez ile adliye ve yeni yerleşim bölgelerini bağlayan hat.'),(9,'Konya Çevre Yolu','otoyol',1,NULL,'Şehir merkezine girmeden transit geçişi sağlayan halka yol.'),(10,'D-330 Konya–Ankara Karayolu','karayolu',1,NULL,'Kuzeye açılan ana karayolu bağlantısı; Kulu ve Cihanbeyli üzerinden geçer.'),(11,'D-715 Konya–Antalya Karayolu','karayolu',8,NULL,'Seydişehir üzerinden Toroslar\'ı aşarak Akdeniz\'e bağlanan güzergâh; manzarası nedeniyle de tercih edilir.'),(12,'D-300 Konya–Afyonkarahisar Karayolu','karayolu',5,NULL,'Batıya açılan, Akşehir üzerinden Ege\'ye bağlanan hat.'),(13,'Konya–Karaman YHT Hattı','yht',1,2022,'Güneye doğru hızlı tren bağlantısını genişleten hat.');
/*!40000 ALTER TABLE `ulasim` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `universite`
--

DROP TABLE IF EXISTS `universite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `universite` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(150) COLLATE utf8mb4_turkish_ci NOT NULL,
  `tur` enum('devlet','vakif') COLLATE utf8mb4_turkish_ci NOT NULL,
  `kurulus_yili` smallint unsigned DEFAULT NULL,
  `ilce_id` smallint unsigned DEFAULT NULL,
  `ogrenci_sayisi` int unsigned DEFAULT NULL,
  `fakulte_sayisi` tinyint unsigned DEFAULT NULL,
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ad` (`ad`),
  KEY `ilce_id` (`ilce_id`),
  CONSTRAINT `universite_ibfk_1` FOREIGN KEY (`ilce_id`) REFERENCES `ilce` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `universite`
--

LOCK TABLES `universite` WRITE;
/*!40000 ALTER TABLE `universite` DISABLE KEYS */;
INSERT INTO `universite` VALUES (1,'Selçuk Üniversitesi','devlet',1975,1,75000,22,'Konya\'nın en köklü ve en büyük üniversitesi. Alaeddin Keykubat Kampüsü şehrin kuzeybatısında geniş bir alana yayılır; tıp, ziraat, veteriner ve mühendislik alanlarında güçlüdür.'),(2,'Necmettin Erbakan Üniversitesi','devlet',2010,1,45000,17,'Selçuk Üniversitesi\'nden ayrılarak kurulmuştur. Meram Tıp Fakültesi, Ahmet Keleşoğlu Eğitim Fakültesi ve ilahiyat alanındaki birimleriyle bilinir.'),(3,'Konya Teknik Üniversitesi','devlet',2018,1,14000,4,'Selçuk Üniversitesi Mühendislik ve Mimarlık Fakültesi temel alınarak kurulan teknik üniversite. Mühendislik, mimarlık ve teknoloji odaklıdır.'),(4,'KTO Karatay Üniversitesi','vakif',2009,3,12000,7,'Konya Ticaret Odası tarafından kurulan vakıf üniversitesi. Hukuk, tıp, mühendislik ve işletme programlarıyla öne çıkar.'),(5,'Konya Gıda ve Tarım Üniversitesi','vakif',2013,1,2000,3,'Gıda mühendisliği, tarım ve biyoteknoloji alanlarında ihtisaslaşmış tematik vakıf üniversitesi.');
/*!40000 ALTER TABLE `universite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_cografi_isaretli`
--

DROP TABLE IF EXISTS `v_cografi_isaretli`;
/*!50001 DROP VIEW IF EXISTS `v_cografi_isaretli`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_cografi_isaretli` AS SELECT 
 1 AS `urun_tipi`,
 1 AS `urun_adi`,
 1 AS `tescil_yili`,
 1 AS `aciklama`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_cografi_olusum_detay`
--

DROP TABLE IF EXISTS `v_cografi_olusum_detay`;
/*!50001 DROP VIEW IF EXISTS `v_cografi_olusum_detay`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_cografi_olusum_detay` AS SELECT 
 1 AS `id`,
 1 AS `olusum_adi`,
 1 AS `olusum_turu`,
 1 AS `ilce_adi`,
 1 AS `yukseklik_m`,
 1 AS `alan_km2`,
 1 AS `uzunluk_km`,
 1 AS `derinlik_m`,
 1 AS `koruma_statusu`,
 1 AS `korunan_alan_mi`,
 1 AS `aciklama`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_el_sanati_detay`
--

DROP TABLE IF EXISTS `v_el_sanati_detay`;
/*!50001 DROP VIEW IF EXISTS `v_el_sanati_detay`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_el_sanati_detay` AS SELECT 
 1 AS `id`,
 1 AS `sanat_adi`,
 1 AS `ilce_adi`,
 1 AS `malzeme`,
 1 AS `durum`,
 1 AS `durum_aciklama`,
 1 AS `aciklama`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_etkinlik_takvimi`
--

DROP TABLE IF EXISTS `v_etkinlik_takvimi`;
/*!50001 DROP VIEW IF EXISTS `v_etkinlik_takvimi`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_etkinlik_takvimi` AS SELECT 
 1 AS `id`,
 1 AS `etkinlik_adi`,
 1 AS `etkinlik_turu`,
 1 AS `ilce_adi`,
 1 AS `baslangic_ay`,
 1 AS `bitis_ay`,
 1 AS `baslangic_ay_adi`,
 1 AS `bitis_ay_adi`,
 1 AS `periyot`,
 1 AS `ilk_yil`,
 1 AS `aciklama`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_genel_arama`
--

DROP TABLE IF EXISTS `v_genel_arama`;
/*!50001 DROP VIEW IF EXISTS `v_genel_arama`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_genel_arama` AS SELECT 
 1 AS `varlik_turu`,
 1 AS `kayit_id`,
 1 AS `ad`,
 1 AS `alt_tur`,
 1 AS `ilce_adi`,
 1 AS `aciklama`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_ilce_ozet`
--

DROP TABLE IF EXISTS `v_ilce_ozet`;
/*!50001 DROP VIEW IF EXISTS `v_ilce_ozet`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_ilce_ozet` AS SELECT 
 1 AS `ilce_id`,
 1 AS `ilce_adi`,
 1 AS `ilce_turu`,
 1 AS `nufus`,
 1 AS `yuzolcumu_km2`,
 1 AS `rakim_m`,
 1 AS `merkeze_uzaklik_km`,
 1 AS `ilce_olus_yili`,
 1 AS `nufus_yogunlugu_km2`,
 1 AS `meshur_yemek_sayisi`,
 1 AS `turistik_yer_sayisi`,
 1 AS `cografi_olusum_sayisi`,
 1 AS `sahsiyet_sayisi`,
 1 AS `el_sanati_sayisi`,
 1 AS `etkinlik_sayisi`,
 1 AS `ilceye_ozgu_yemekler`,
 1 AS `aciklama`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_restoran_detay`
--

DROP TABLE IF EXISTS `v_restoran_detay`;
/*!50001 DROP VIEW IF EXISTS `v_restoran_detay`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_restoran_detay` AS SELECT 
 1 AS `id`,
 1 AS `restoran_adi`,
 1 AS `ilce_adi`,
 1 AS `mutfak_turu`,
 1 AS `meshur_yemek`,
 1 AS `kurulus_yili`,
 1 AS `fiyat_araligi`,
 1 AS `puan`,
 1 AS `adres_tarif`,
 1 AS `aciklama`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_sahsiyet_detay`
--

DROP TABLE IF EXISTS `v_sahsiyet_detay`;
/*!50001 DROP VIEW IF EXISTS `v_sahsiyet_detay`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_sahsiyet_detay` AS SELECT 
 1 AS `id`,
 1 AS `sahsiyet_adi`,
 1 AS `lakap`,
 1 AS `alan`,
 1 AS `dogum_yili`,
 1 AS `olum_yili`,
 1 AS `yasadigi_yil_sayisi`,
 1 AS `iliskili_ilce`,
 1 AS `konya_baglantisi`,
 1 AS `eser_sayisi`,
 1 AS `eserleri`,
 1 AS `aciklama`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_tablo_rehberi`
--

DROP TABLE IF EXISTS `v_tablo_rehberi`;
/*!50001 DROP VIEW IF EXISTS `v_tablo_rehberi`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_tablo_rehberi` AS SELECT 
 1 AS `tablo_adi`,
 1 AS `aciklama`,
 1 AS `yaklasik_satir_sayisi`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_tarim_uretim_detay`
--

DROP TABLE IF EXISTS `v_tarim_uretim_detay`;
/*!50001 DROP VIEW IF EXISTS `v_tarim_uretim_detay`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_tarim_uretim_detay` AS SELECT 
 1 AS `urun_adi`,
 1 AS `urun_turu`,
 1 AS `turkiye_siralamasi`,
 1 AS `yil`,
 1 AS `uretim_ton`,
 1 AS `ekilen_alan_dekar`,
 1 AS `dekar_basina_verim_kg`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_turistik_yer_detay`
--

DROP TABLE IF EXISTS `v_turistik_yer_detay`;
/*!50001 DROP VIEW IF EXISTS `v_turistik_yer_detay`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_turistik_yer_detay` AS SELECT 
 1 AS `id`,
 1 AS `yer_adi`,
 1 AS `yer_turu`,
 1 AS `ilce_adi`,
 1 AS `donem`,
 1 AS `donem_baslangic`,
 1 AS `donem_bitis`,
 1 AS `yapim_yili`,
 1 AS `yapim_yili_metin`,
 1 AS `yaptiran`,
 1 AS `mimar`,
 1 AS `unesco_durumu`,
 1 AS `ziyarete_acik`,
 1 AS `ucretli`,
 1 AS `yillik_ziyaretci`,
 1 AS `enlem`,
 1 AS `boylam`,
 1 AS `aciklama`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_ulasim_detay`
--

DROP TABLE IF EXISTS `v_ulasim_detay`;
/*!50001 DROP VIEW IF EXISTS `v_ulasim_detay`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_ulasim_detay` AS SELECT 
 1 AS `id`,
 1 AS `hat_adi`,
 1 AS `ulasim_turu`,
 1 AS `ilce_adi`,
 1 AS `acilis_yili`,
 1 AS `aciklama`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_universite_detay`
--

DROP TABLE IF EXISTS `v_universite_detay`;
/*!50001 DROP VIEW IF EXISTS `v_universite_detay`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_universite_detay` AS SELECT 
 1 AS `id`,
 1 AS `universite_adi`,
 1 AS `tur`,
 1 AS `kurulus_yili`,
 1 AS `ilce_adi`,
 1 AS `ogrenci_sayisi`,
 1 AS `fakulte_sayisi`,
 1 AS `kacinci_yilinda`,
 1 AS `aciklama`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_veri_eksikleri`
--

DROP TABLE IF EXISTS `v_veri_eksikleri`;
/*!50001 DROP VIEW IF EXISTS `v_veri_eksikleri`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_veri_eksikleri` AS SELECT 
 1 AS `ilce_adi`,
 1 AS `yemek`,
 1 AS `turistik_yer`,
 1 AS `yerlesim`,
 1 AS `cografi_olusum`,
 1 AS `sahsiyet`,
 1 AS `toplam_kayit`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_yemek_detay`
--

DROP TABLE IF EXISTS `v_yemek_detay`;
/*!50001 DROP VIEW IF EXISTS `v_yemek_detay`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_yemek_detay` AS SELECT 
 1 AS `yemek_id`,
 1 AS `yemek_adi`,
 1 AS `kategori`,
 1 AS `ana_malzeme`,
 1 AS `pisirme_yontemi`,
 1 AS `servis_sicakligi`,
 1 AS `ogun`,
 1 AS `mevsim`,
 1 AS `zorluk`,
 1 AS `vejetaryen`,
 1 AS `cografi_isaret`,
 1 AS `tescil_yili`,
 1 AS `ort_kalori_porsiyon`,
 1 AS `hazirlama_dk`,
 1 AS `pisirme_dk`,
 1 AS `toplam_sure_dk`,
 1 AS `populerlik`,
 1 AS `kaynak_ilce`,
 1 AS `meshur_oldugu_ilceler`,
 1 AS `malzemeler`,
 1 AS `tarif_adim_sayisi`,
 1 AS `aciklama`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_yemek_malzeme_liste`
--

DROP TABLE IF EXISTS `v_yemek_malzeme_liste`;
/*!50001 DROP VIEW IF EXISTS `v_yemek_malzeme_liste`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_yemek_malzeme_liste` AS SELECT 
 1 AS `yemek_id`,
 1 AS `yemek_adi`,
 1 AS `malzeme_id`,
 1 AS `malzeme_adi`,
 1 AS `malzeme_turu`,
 1 AS `yerel_urun_mu`,
 1 AS `miktar`,
 1 AS `birim`,
 1 AS `zorunlu`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_yemek_tarif`
--

DROP TABLE IF EXISTS `v_yemek_tarif`;
/*!50001 DROP VIEW IF EXISTS `v_yemek_tarif`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_yemek_tarif` AS SELECT 
 1 AS `yemek_id`,
 1 AS `yemek_adi`,
 1 AS `tarif`,
 1 AS `tarif_toplam_dk`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `yemek`
--

DROP TABLE IF EXISTS `yemek`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `yemek` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  `kategori_id` smallint unsigned NOT NULL,
  `ana_malzeme` varchar(120) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `pisirme_yontemi` enum('firin','tandir','sac','tencere','izgara','kizartma','haslama','pisirilmez') COLLATE utf8mb4_turkish_ci DEFAULT 'tencere',
  `servis_sicakligi` enum('sicak','ilik','soguk') COLLATE utf8mb4_turkish_ci DEFAULT 'sicak',
  `ogun` set('kahvalti','ogle','aksam','ara_ogun','ozel_gun') COLLATE utf8mb4_turkish_ci DEFAULT 'ogle',
  `mevsim` set('ilkbahar','yaz','sonbahar','kis') COLLATE utf8mb4_turkish_ci DEFAULT 'ilkbahar,yaz,sonbahar,kis',
  `cografi_isaret` tinyint(1) DEFAULT '0' COMMENT 'Türk Patent ve Marka Kurumu coğrafi işaret tescili var mı',
  `tescil_yili` smallint unsigned DEFAULT NULL,
  `vejetaryen` tinyint(1) DEFAULT '0',
  `ort_kalori_porsiyon` smallint unsigned DEFAULT NULL,
  `hazirlama_dk` smallint unsigned DEFAULT NULL,
  `pisirme_dk` smallint unsigned DEFAULT NULL,
  `zorluk` enum('kolay','orta','zor') COLLATE utf8mb4_turkish_ci DEFAULT 'orta',
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  `populerlik` tinyint DEFAULT '5' COMMENT 'Meşhurluk/bilinirlik 1-10 (10=Konya ile en özdeşleşmiş)',
  PRIMARY KEY (`id`),
  KEY `kategori_id` (`kategori_id`),
  CONSTRAINT `yemek_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `yemek_kategori` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Konya mutfağına ait yemek, tatlı ve içecekler';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yemek`
--

LOCK TABLES `yemek` WRITE;
/*!40000 ALTER TABLE `yemek` DISABLE KEYS */;
INSERT INTO `yemek` VALUES (1,'Etli Ekmek',3,'Kıyma, hamur','firin','sicak','ogle,aksam','ilkbahar,yaz,sonbahar,kis',1,NULL,0,700,60,12,'orta','Konya\'nın simgesi olan, uzun ve ince açılmış hamurun üzerine kıyma harcı sürülerek taş fırında pişirilen lezzet. Bir metreye varan boylarda servis edilir.',10),(2,'Konya Fırın Kebabı',2,'Kuzu eti','firin','sicak','ogle,aksam','ilkbahar,yaz,sonbahar,kis',1,NULL,0,650,20,300,'orta','Kuzu kol ve kaburgasının tuz dışında baharat kullanılmadan, taş fırında kendi yağıyla saatlerce pişirilmesiyle hazırlanır. Yanında soğan ve yağlı somun ile sunulur.',10),(3,'Bamya Çorbası',1,'Kuru bamya, kuzu eti','tencere','sicak','ogle,aksam,ozel_gun','ilkbahar,yaz,sonbahar,kis',1,NULL,0,180,25,60,'orta','İpe dizilerek kurutulan minik Konya bamyasıyla yapılan, limon ekşisiyle tatlandırılan düğün ve bayram çorbası.',9),(4,'Arabaşı',1,'Tavuk, un hamuru','tencere','sicak','aksam','sonbahar,kis',0,NULL,0,420,40,60,'zor','Baharatlı tavuk suyu çorbasının yanında kaşıkla kesilen soğuk hamurun yutularak yendiği, kış gecelerine özgü komşuluk yemeği.',7),(5,'Tirit',2,'Kuzu eti, yufka ekmeği','tencere','sicak','ogle,aksam,ozel_gun','ilkbahar,yaz,sonbahar,kis',0,NULL,0,600,25,120,'orta','Kurutulmuş yufka ekmeğin et suyuyla ıslatılıp üzerine haşlanmış kuzu eti ve yağ gezdirilmesiyle yapılan geleneksel yemek.',9),(6,'Sac Arası (Sac Böreği)',3,'Yufka, peynir veya patates','sac','sicak','kahvalti,ara_ogun','ilkbahar,yaz,sonbahar,kis',0,NULL,1,380,30,10,'kolay','İnce açılmış yufkanın iç harçla katlanıp sacda kızartılmasıyla yapılan börek.',8),(7,'Konya Mevlana Böreği',3,'Yufka, kıyma','firin','sicak','ogle','ilkbahar,yaz,sonbahar,kis',0,NULL,0,450,45,40,'orta','Yufkaların kat kat dizilip kıymalı harçla fırınlanmasıyla yapılan, adını Mevlana\'dan alan börek.',8),(8,'Düğün Pilavı',5,'Pirinç, kuzu eti','tencere','sicak','ogle,aksam,ozel_gun','ilkbahar,yaz,sonbahar,kis',0,NULL,0,520,20,45,'kolay','Konya düğünlerinin klasiği; bol tereyağlı, etli pirinç pilavı.',7),(9,'Bulgur Pilavı (Konya usulü)',5,'Bulgur, tereyağı','tencere','sicak','ogle,aksam','ilkbahar,yaz,sonbahar,kis',0,NULL,1,380,10,30,'kolay','Konya\'nın kendi bulguru ile yapılan, tereyağlı ve soğanlı pilav.',5),(10,'Ayran Aşı Çorbası',1,'Yoğurt, buğday','tencere','soguk','ogle','yaz',0,NULL,1,150,15,40,'kolay','Yaz aylarında soğuk servis edilen, yoğurt ve nane esaslı ferahlatıcı çorba.',4),(11,'Tarhana Çorbası',1,'Tarhana','tencere','sicak','kahvalti,aksam','sonbahar,kis',0,NULL,1,160,5,25,'kolay','Yaz sonunda hazırlanıp kurutulan tarhanadan yapılan kış çorbası.',6),(12,'Bulamaç Çorbası',1,'Un, süt','tencere','sicak','kahvalti','kis',0,NULL,1,200,5,20,'kolay','Un kavrularak hazırlanan, kış sabahlarına özgü kıvamlı çorba.',3),(13,'Ekşili Çorba',1,'Nohut, bulgur, erik ekşisi','tencere','sicak','ogle','sonbahar,kis',0,NULL,1,210,20,50,'orta','Erik veya limon ekşisiyle tatlandırılan, nohutlu köy çorbası.',3),(14,'Toyga (Yoğurt) Çorbası',1,'Yoğurt, buğday','tencere','sicak','ogle','sonbahar,kis',0,NULL,1,190,10,40,'kolay','Yarma buğday ve yoğurtla yapılan, nane yağı gezdirilen çorba.',3),(15,'Kaşık Dolması',4,'Bulgur, kıyma','tencere','sicak','ogle,aksam','ilkbahar,yaz',0,NULL,0,320,40,30,'orta','İç harcın kaşıkla şekillendirilerek pişirildiği, yapraksız dolma çeşidi.',5),(16,'Etli Kabak Yemeği',4,'Sakız kabağı, kuzu eti','tencere','sicak','ogle,aksam','yaz',0,NULL,0,280,15,45,'kolay','Yaz aylarında bol kabakla pişirilen ev yemeği.',4),(17,'Sıkma (Bozkır Sıkması)',3,'Yufka, peynir, kıyma','sac','sicak','kahvalti,ara_ogun','ilkbahar,yaz,sonbahar,kis',0,NULL,0,340,20,8,'kolay','Sacda pişen yufkanın iç harçla dürüm gibi sıkılmasıyla hazırlanan Bozkır lezzeti.',3),(18,'Kalın Tatlısı',6,'Un, pekmez, tereyağı','tencere','sicak','ozel_gun','sonbahar,kis',0,NULL,1,480,10,30,'orta','Un ve tereyağının kavrulup üzüm pekmezi ile karıştırılmasıyla yapılan, lohusa ve kış tatlısı.',3),(19,'Zerde',6,'Pirinç, safran','tencere','soguk','ozel_gun','ilkbahar,yaz,sonbahar,kis',0,NULL,1,300,10,45,'kolay','Safranla sarartılan, düğünlerde pilavın yanında ikram edilen pirinç tatlısı.',6),(20,'Ekmek Kadayıfı',6,'Kadayıf ekmeği, şeker','tencere','sicak','ara_ogun','ilkbahar,yaz,sonbahar,kis',0,NULL,1,520,10,25,'kolay','Akşehir çevresinde meşhur olan, kaymakla servis edilen şerbetli tatlı.',7),(21,'Cevizli Sucuk (Bandırma)',6,'Ceviz, üzüm pekmezi','pisirilmez','soguk','ara_ogun','sonbahar',0,NULL,1,410,60,30,'orta','Ceviz içlerinin ipe dizilip pekmezli nişasta karışımına batırılarak kurutulmasıyla yapılır.',6),(22,'Pekmez',12,'Üzüm','tencere','soguk','kahvalti','sonbahar',0,NULL,1,290,120,240,'zor','Güneysınır ve Bozkır bağlarından toplanan üzümün kaynatılmasıyla elde edilir.',4),(23,'Mevlana Şekeri',11,'Şeker, nişasta','tencere','soguk','ara_ogun','ilkbahar,yaz,sonbahar,kis',0,NULL,1,350,20,40,'orta','Konya\'ya özgü, hediyelik olarak da satılan geleneksel şekerleme.',8),(24,'Konya Tandır Kebabı',2,'Kuzu eti','tandir','sicak','ogle,aksam','ilkbahar,yaz,sonbahar,kis',0,NULL,0,620,15,240,'orta','Kuzunun tandırda asılarak kendi yağıyla pişirilmesi.',8),(25,'Su Böreği',3,'Yufka, peynir','firin','sicak','kahvalti,ogle','ilkbahar,yaz,sonbahar,kis',0,NULL,1,430,60,45,'zor','Haşlanmış yufkaların kat kat dizilmesiyle yapılan klasik börek.',5),(26,'Etli Nohut Yemeği',2,'Nohut, kuzu eti','tencere','sicak','ogle,aksam','sonbahar,kis',0,NULL,0,340,15,90,'kolay','Konya sofralarında pilavın yanında sık tüketilen yemek.',6),(27,'Yağlı Somun',3,'Un, maya','firin','sicak','kahvalti,ogle','ilkbahar,yaz,sonbahar,kis',0,NULL,1,300,90,20,'orta','Fırın kebabının yanında ikram edilen, hamuru yağla yoğrulmuş yuvarlak ekmek.',4),(28,'Kuru Bamya',10,'Bamya','pisirilmez','soguk','ogle','yaz',1,NULL,1,40,120,0,'kolay','Toplanan minik bamyaların ipe dizilerek gölgede kurutulması; çorbanın ana malzemesi.',3),(29,'Sac Kavurma',2,'Kuzu eti, biber','sac','sicak','aksam','ilkbahar,yaz,sonbahar,kis',0,NULL,0,540,15,35,'kolay','Sacda bol soğan ve biberle kavrulan et yemeği.',7),(30,'Mercimekli Bulgur Köftesi',9,'Kırmızı mercimek, ince bulgur','haslama','soguk','ara_ogun','ilkbahar,yaz,sonbahar,kis',0,NULL,1,220,30,20,'kolay','Ev toplantılarında ikram edilen soğuk köfte.',3),(31,'Erişte',3,'Un, yumurta','haslama','sicak','ogle,aksam','sonbahar,kis',0,NULL,1,360,120,20,'orta','Yaz sonunda kesilip kurutulan, kışın tereyağı ve cevizle servis edilen hamur.',4),(32,'Kesme Çorbası',1,'Un, yoğurt','tencere','sicak','aksam','sonbahar,kis',0,NULL,1,230,25,30,'kolay','Elde kesilen minik hamurlarla yapılan çorba.',3),(33,'İrmik Helvası',6,'İrmik, tereyağı','tencere','sicak','ozel_gun','ilkbahar,yaz,sonbahar,kis',0,NULL,1,400,5,30,'kolay','Hayır ve mevlitlerde dağıtılan geleneksel helva.',5),(34,'Un Helvası',6,'Un, tereyağı, şeker','tencere','sicak','ozel_gun','sonbahar,kis',0,NULL,1,430,5,30,'kolay','Kavrulmuş undan yapılan, cenaze ve hayır sofralarının helvası.',3),(35,'Akşehir Kirazı',12,'Kiraz','pisirilmez','soguk','ara_ogun','yaz',1,NULL,1,60,0,0,'kolay','Coğrafi işaretli, iri taneli ve sert etli kiraz çeşidi.',7),(36,'Ereğli Beyaz Kirazı',12,'Kiraz','pisirilmez','soguk','ara_ogun','yaz',1,NULL,1,58,0,0,'kolay','Sarı-beyaz kabuklu, coğrafi işaretli Ereğli kirazı.',4),(37,'Karapınar Sarı Kavunu',12,'Kavun','pisirilmez','soguk','ara_ogun','yaz',0,NULL,1,50,0,0,'kolay','Karapınar\'ın kumlu topraklarında yetişen aromalı kavun.',3),(38,'Konya Bulguru',12,'Buğday','haslama','soguk','ogle','ilkbahar,yaz,sonbahar,kis',0,NULL,1,340,0,0,'kolay','Kaynatılıp kurutularak kırılan sert buğdaydan elde edilen, yöre mutfağının temel ürünü.',6),(39,'Küflü Tulum Peyniri',8,'Koyun sütü','pisirilmez','soguk','kahvalti','ilkbahar,yaz,sonbahar,kis',0,NULL,1,380,0,0,'zor','Toros yaylalarında obruk ve mağaralarda olgunlaştırılan keskin aromalı peynir.',2),(40,'Nohut Dürümü',3,'Nohut, yufka','tencere','sicak','ogle','ilkbahar,yaz,sonbahar,kis',0,NULL,1,390,10,60,'kolay','Etli nohudun yufkaya sarılarak yenmesiyle oluşan sokak lezzeti.',3),(41,'Fırın Sütlaç',6,'Süt, pirinç','firin','soguk','ara_ogun','ilkbahar,yaz,sonbahar,kis',0,NULL,1,290,10,45,'kolay','Üzeri fırında kızartılan sütlü tatlı.',5),(42,'Konya Ayranı',7,'Yoğurt','pisirilmez','soguk','ogle,aksam','ilkbahar,yaz,sonbahar,kis',0,NULL,1,80,5,0,'kolay','Etli ekmek ve fırın kebabının değişmez eşlikçisi, çalkalanarak hazırlanan köpüklü ayran.',5),(43,'Kaynar (Lohusa Şerbeti)',7,'Tarçın, karanfil, zencefil','tencere','sicak','ozel_gun','sonbahar,kis',0,NULL,1,140,10,25,'kolay','Doğum sonrası ve kış gecelerinde ikram edilen baharatlı sıcak içecek.',2),(44,'Menengiç Kahvesi',7,'Menengiç çekirdeği','tencere','sicak','ara_ogun','ilkbahar,yaz,sonbahar,kis',0,NULL,1,110,5,10,'kolay','Toros eteklerinde toplanan menengiçten yapılan sütlü kahve.',5),(45,'Salça (Ev Yapımı)',10,'Domates, biber','pisirilmez','soguk','ogle,aksam','sonbahar',0,NULL,1,25,180,0,'orta','Konya evlerinde güneşte kurutularak yapılan kışlık salça.',2),(46,'Turşu',10,'Lahana, salatalık, biber','pisirilmez','soguk','ogle,aksam','sonbahar,kis',0,NULL,1,20,60,0,'kolay','Kış boyunca sofraların yanında tüketilen çeşitli turşular.',2),(47,'Tandır Ekmeği',3,'Un, maya','tandir','sicak','kahvalti,ogle','ilkbahar,yaz,sonbahar,kis',0,NULL,1,270,90,15,'orta','Köylerde tandır duvarına yapıştırılarak pişirilen ince ekmek.',4),(48,'Kaymaklı Kadayıf',6,'Tel kadayıf, kaymak','firin','sicak','ara_ogun','ilkbahar,yaz,sonbahar,kis',0,NULL,1,540,20,35,'orta','Kaymakla servis edilen şerbetli tel kadayıf.',6),(49,'Bozkır Cevizi',12,'Ceviz','pisirilmez','soguk','ara_ogun','sonbahar',0,NULL,1,650,0,0,'kolay','İnce kabuklu, yağ oranı yüksek Bozkır cevizi.',2),(50,'Taşkent Elması',12,'Elma','pisirilmez','soguk','ara_ogun','sonbahar',0,NULL,1,52,0,0,'kolay','Yüksek rakımda yetişen, sert ve aromatik elma çeşidi.',2);
/*!40000 ALTER TABLE `yemek` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yemek_ilce`
--

DROP TABLE IF EXISTS `yemek_ilce`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `yemek_ilce` (
  `yemek_id` int unsigned NOT NULL,
  `ilce_id` smallint unsigned NOT NULL,
  `meshurluk` enum('kaynak','cok_yaygin','yaygin') COLLATE utf8mb4_turkish_ci DEFAULT 'yaygin' COMMENT 'kaynak = yemeğin çıkış noktası',
  `not_metni` varchar(255) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  PRIMARY KEY (`yemek_id`,`ilce_id`),
  KEY `ilce_id` (`ilce_id`),
  CONSTRAINT `yemek_ilce_ibfk_1` FOREIGN KEY (`yemek_id`) REFERENCES `yemek` (`id`) ON DELETE CASCADE,
  CONSTRAINT `yemek_ilce_ibfk_2` FOREIGN KEY (`ilce_id`) REFERENCES `ilce` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Hangi yemek hangi ilçede meşhur';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yemek_ilce`
--

LOCK TABLES `yemek_ilce` WRITE;
/*!40000 ALTER TABLE `yemek_ilce` DISABLE KEYS */;
INSERT INTO `yemek_ilce` VALUES (1,1,'cok_yaygin',NULL),(1,2,'cok_yaygin',NULL),(1,3,'kaynak','Konya merkezin simgesi; tarihi çarşı çevresindeki taş fırınlar meşhurdur.'),(1,4,'yaygin',NULL),(2,1,'cok_yaygin',NULL),(2,2,'cok_yaygin',NULL),(2,3,'kaynak','Fırın kebabının klasik adresi merkez ilçelerdir.'),(3,2,'cok_yaygin',NULL),(3,3,'kaynak','Kuru bamya çorbası düğün sofrasının açılış yemeğidir.'),(3,7,'yaygin','Çumra bamyası çorbada tercih edilir.'),(4,5,'yaygin',NULL),(4,9,'kaynak','Arabaşı geleneği Ilgın ve çevresinde kış gecelerinde sürer.'),(4,13,'cok_yaygin',NULL),(4,14,'yaygin',NULL),(5,3,'cok_yaygin',NULL),(5,12,'yaygin',NULL),(5,16,'yaygin',NULL),(6,2,'cok_yaygin',NULL),(6,15,'yaygin',NULL),(7,3,'kaynak',NULL),(8,3,'cok_yaygin','Düğün ve mevlit sofralarının değişmezi.'),(8,7,'cok_yaygin',NULL),(9,7,'cok_yaygin','Çumra bulguru ile yapılır.'),(9,20,'yaygin',NULL),(10,10,'yaygin',NULL),(10,12,'yaygin',NULL),(11,15,'cok_yaygin',NULL),(11,19,'yaygin',NULL),(12,17,'yaygin',NULL),(13,15,'kaynak',NULL),(13,30,'yaygin',NULL),(14,16,'yaygin',NULL),(15,2,'yaygin',NULL),(15,3,'yaygin',NULL),(16,7,'yaygin',NULL),(17,15,'kaynak','Bozkır sıkması ilçenin en bilinen lezzetidir.'),(17,19,'cok_yaygin',NULL),(17,23,'yaygin',NULL),(18,15,'yaygin',NULL),(18,22,'yaygin',NULL),(19,3,'cok_yaygin',NULL),(20,5,'kaynak','Akşehir ekmek kadayıfı ilçenin tatlı geleneğidir.'),(21,15,'kaynak',NULL),(21,17,'yaygin',NULL),(21,22,'cok_yaygin',NULL),(22,15,'cok_yaygin',NULL),(22,22,'kaynak','Güneysınır bağlarının pekmezi meşhurdur.'),(23,3,'kaynak',NULL),(24,3,'yaygin',NULL),(24,10,'yaygin',NULL),(25,2,'cok_yaygin',NULL),(26,3,'cok_yaygin',NULL),(27,3,'kaynak','Fırın kebabının yanında verilen somun.'),(28,3,'cok_yaygin',NULL),(28,7,'kaynak','Çumra ve çevresinde ipe dizilerek kurutulur.'),(29,15,'yaygin',NULL),(29,19,'yaygin',NULL),(30,3,'yaygin',NULL),(31,13,'yaygin',NULL),(31,16,'yaygin',NULL),(32,9,'yaygin',NULL),(33,3,'cok_yaygin',NULL),(34,15,'yaygin',NULL),(35,5,'kaynak','Coğrafi işaretli Akşehir kirazı.'),(36,4,'kaynak','Coğrafi işaretli Ereğli beyaz kirazı.'),(37,10,'kaynak',NULL),(38,7,'kaynak',NULL),(38,20,'cok_yaygin',NULL),(39,19,'kaynak',NULL),(39,23,'cok_yaygin',NULL),(40,3,'yaygin',NULL),(41,3,'yaygin',NULL),(42,1,'cok_yaygin',NULL),(42,3,'cok_yaygin',NULL),(43,2,'yaygin',NULL),(43,3,'yaygin',NULL),(44,19,'yaygin',NULL),(44,23,'yaygin',NULL),(45,7,'cok_yaygin',NULL),(46,2,'cok_yaygin',NULL),(47,15,'yaygin',NULL),(47,30,'yaygin',NULL),(48,3,'yaygin',NULL),(49,15,'kaynak',NULL),(49,30,'cok_yaygin',NULL),(50,19,'cok_yaygin',NULL),(50,23,'kaynak',NULL);
/*!40000 ALTER TABLE `yemek_ilce` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yemek_kategori`
--

DROP TABLE IF EXISTS `yemek_kategori`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `yemek_kategori` (
  `id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(60) COLLATE utf8mb4_turkish_ci NOT NULL,
  `aciklama` varchar(255) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ad` (`ad`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Çorba, et yemeği, hamur işi, tatlı, içecek vb.';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yemek_kategori`
--

LOCK TABLES `yemek_kategori` WRITE;
/*!40000 ALTER TABLE `yemek_kategori` DISABLE KEYS */;
INSERT INTO `yemek_kategori` VALUES (1,'Çorba','Konya mutfağında öğün başlangıcı ve düğün sofralarının vazgeçilmezi'),(2,'Et Yemeği','Kuzu ve dana etiyle hazırlanan ana yemekler'),(3,'Hamur İşi','Börek, ekmek, mantı türü hamur ürünleri'),(4,'Sebze Yemeği','Zeytinyağlı ve etli sebze yemekleri'),(5,'Pilav','Bulgur ve pirinç pilavları'),(6,'Tatlı','Hamur, süt ve şerbetli tatlılar'),(7,'İçecek','Sıcak ve soğuk geleneksel içecekler'),(8,'Kahvaltılık','Sabah sofrası ürünleri'),(9,'Meze ve Salata','Yanında servis edilen soğuk lezzetler'),(10,'Kışlık','Kurutma, salça ve turşu gibi kışa hazırlıklar'),(11,'Şekerleme','Şeker ve helva türleri'),(12,'Yöresel Ürün','Coğrafi işaretli veya yöreye özgü gıda ürünleri');
/*!40000 ALTER TABLE `yemek_kategori` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yemek_malzeme`
--

DROP TABLE IF EXISTS `yemek_malzeme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `yemek_malzeme` (
  `yemek_id` int unsigned NOT NULL,
  `malzeme_id` int unsigned NOT NULL,
  `miktar` decimal(7,2) DEFAULT NULL,
  `birim` enum('gr','kg','adet','su_bardagi','yemek_kasigi','cay_kasigi','litre','tutam','demet') COLLATE utf8mb4_turkish_ci DEFAULT 'gr',
  `zorunlu` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`yemek_id`,`malzeme_id`),
  KEY `malzeme_id` (`malzeme_id`),
  CONSTRAINT `yemek_malzeme_ibfk_1` FOREIGN KEY (`yemek_id`) REFERENCES `yemek` (`id`) ON DELETE CASCADE,
  CONSTRAINT `yemek_malzeme_ibfk_2` FOREIGN KEY (`malzeme_id`) REFERENCES `malzeme` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='4 kişilik porsiyon için yaklaşık malzeme miktarları';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yemek_malzeme`
--

LOCK TABLES `yemek_malzeme` WRITE;
/*!40000 ALTER TABLE `yemek_malzeme` DISABLE KEYS */;
INSERT INTO `yemek_malzeme` VALUES (1,2,400.00,'gr',1),(1,5,2.00,'adet',1),(1,6,2.00,'adet',1),(1,7,2.00,'adet',1),(1,8,1.00,'demet',0),(1,12,500.00,'gr',1),(1,28,50.00,'gr',0),(1,29,1.00,'cay_kasigi',1),(1,31,1.00,'cay_kasigi',0),(1,48,7.00,'gr',1),(1,52,300.00,'gr',1),(2,1,1500.00,'gr',1),(2,5,2.00,'adet',0),(2,29,2.00,'yemek_kasigi',1),(3,1,300.00,'gr',1),(3,4,100.00,'gr',1),(3,5,1.00,'adet',1),(3,22,2.00,'yemek_kasigi',1),(3,29,1.00,'cay_kasigi',1),(3,38,1.00,'adet',1),(3,49,1.00,'yemek_kasigi',1),(4,3,500.00,'gr',1),(4,12,300.00,'gr',1),(4,29,1.00,'cay_kasigi',1),(4,31,1.00,'yemek_kasigi',1),(4,38,1.00,'adet',0),(4,42,50.00,'gr',1),(4,49,1.00,'yemek_kasigi',1),(5,1,600.00,'gr',1),(5,5,1.00,'adet',1),(5,22,3.00,'yemek_kasigi',1),(5,29,1.00,'cay_kasigi',1),(5,44,4.00,'adet',1),(6,8,1.00,'demet',0),(6,10,2.00,'adet',0),(6,23,200.00,'gr',1),(6,27,3.00,'yemek_kasigi',1),(6,44,4.00,'adet',1),(8,1,300.00,'gr',1),(8,15,2.00,'su_bardagi',1),(8,22,3.00,'yemek_kasigi',1),(8,29,1.00,'cay_kasigi',1),(9,5,1.00,'adet',1),(9,14,2.00,'su_bardagi',1),(9,22,2.00,'yemek_kasigi',1),(9,49,1.00,'yemek_kasigi',1),(10,16,1.00,'su_bardagi',1),(10,21,500.00,'gr',1),(10,29,1.00,'cay_kasigi',1),(10,32,1.00,'yemek_kasigi',1),(11,22,2.00,'yemek_kasigi',1),(11,49,1.00,'yemek_kasigi',0),(11,50,4.00,'yemek_kasigi',1),(18,12,1.00,'su_bardagi',1),(18,22,150.00,'gr',1),(18,40,1.00,'su_bardagi',1),(19,15,1.00,'su_bardagi',1),(19,37,1.00,'tutam',1),(19,41,1.00,'su_bardagi',1),(19,42,2.00,'yemek_kasigi',1),(21,40,1.00,'litre',1),(21,42,150.00,'gr',1),(21,43,300.00,'gr',1),(43,34,1.00,'cay_kasigi',1),(43,35,5.00,'adet',1),(43,36,1.00,'cay_kasigi',1),(43,41,3.00,'yemek_kasigi',1),(43,52,1.00,'litre',1);
/*!40000 ALTER TABLE `yemek_malzeme` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yerlesim`
--

DROP TABLE IF EXISTS `yerlesim`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `yerlesim` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad` varchar(80) COLLATE utf8mb4_turkish_ci NOT NULL,
  `ilce_id` smallint unsigned NOT NULL,
  `tur` enum('mahalle','koy','belde','antik_yerlesim','sit_alani') COLLATE utf8mb4_turkish_ci NOT NULL,
  `nufus` int unsigned DEFAULT NULL,
  `rakim_m` smallint unsigned DEFAULT NULL,
  `one_cikan_ozellik` varchar(255) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `aciklama` text COLLATE utf8mb4_turkish_ci,
  PRIMARY KEY (`id`),
  KEY `ilce_id` (`ilce_id`),
  CONSTRAINT `yerlesim_ibfk_1` FOREIGN KEY (`ilce_id`) REFERENCES `ilce` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Öne çıkan mahalle, köy ve tarihi yerleşimler';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yerlesim`
--

LOCK TABLES `yerlesim` WRITE;
/*!40000 ALTER TABLE `yerlesim` DISABLE KEYS */;
INSERT INTO `yerlesim` VALUES (1,'Sille',1,'sit_alani',NULL,1150,'Tarihi Rum köyü','Bin yılı aşkın geçmişiyle taş mimarisi, Aya Elenia Kilisesi ve kaya kiliseleriyle ünlü tarihi yerleşim.'),(2,'Kilistra (Gökyurt)',2,'antik_yerlesim',NULL,1400,'Kayaya oyulmuş erken Hristiyanlık yerleşimi','Aziz Paulus\'un geçtiği rivayet edilen, kayaya oyulmuş kilise ve konutlarıyla bilinen antik yerleşim.'),(3,'Çatalhöyük',7,'antik_yerlesim',NULL,1000,'UNESCO Dünya Mirası','M.Ö. 7400 dolaylarına tarihlenen, dünyanın bilinen en eski kent yerleşimlerinden biri.'),(4,'Meram Bağları',2,'mahalle',NULL,1080,'Mesire ve bağ kültürü','Yüzyıllardır Konyalıların mesire alanı olan, su değirmenleri ve bağlarıyla anılan bölge.'),(5,'İvriz',4,'sit_alani',NULL,1200,'Hitit kaya kabartması','Geç Hitit dönemine ait tarım tanrısı Tarhunza kabartmasının bulunduğu yerleşim.'),(6,'Eflatunpınar',6,'antik_yerlesim',NULL,1150,'Hitit su anıtı','Hitit döneminden kalma anıtsal su yapısı.'),(7,'Ladik',14,'mahalle',NULL,1020,'Antik Laodikeia Katakekaumene','Antik dönemde önemli bir yol kavşağı olan yerleşim.'),(8,'Yerköprü',19,'sit_alani',NULL,900,'Doğal şelale ve traverten','Göksu üzerindeki doğal köprü ve şelale ile ünlü mevki.'),(9,'Boncuklu',7,'antik_yerlesim',NULL,1000,'Çatalhöyük öncesi Neolitik yerleşim','Ova tabanında, yerleşik hayata geçişin erken evresini belgeleyen kazı alanı.'),(10,'Fasıllar',6,'koy',NULL,1200,'Devasa Hitit anıtı','Beyşehir\'e bağlı, Hitit dönemi anıtıyla tanınan dağ köyü.'),(11,'Zengibar',15,'antik_yerlesim',NULL,1500,'Isaura antik kenti','Bozkır\'ın dağlık kesiminde, antik Isaura kentinin kalıntılarını barındıran alan.'),(12,'Dedemli',15,'belde',NULL,1300,'Bozkır\'ın en büyük yerleşimlerinden','Toros eteklerinde, hayvancılık ve kuru tarımla geçinen köklü bir belde.'),(13,'Kaşınhanı',2,'mahalle',NULL,1010,'Türkiye havuç üretiminin merkezi','Havuç yıkama-paketleme tesisleriyle bir tarımsal küme oluşturmuş yerleşim.'),(14,'Sarayönü Ladik',14,'antik_yerlesim',NULL,1050,'Laodikeia Katakekaumene','Roma dönemi kentinin üzerine kurulmuş, adını antik yerleşimden alan kasaba.'),(15,'Halkapınar',28,'mahalle',NULL,1100,'Ereğli\'ye komşu su kaynakları','Toros eteklerindeki su kaynaklarıyla bilinen ilçe merkezi.'),(16,'Apa',7,'koy',NULL,1010,'Apa Barajı','Çarşamba Çayı üzerindeki baraj ile anılan Çumra köyü.'),(17,'Gökyurt',2,'koy',NULL,1400,'Kilistra antik kenti','Kayaya oyulmuş erken Hıristiyanlık dönemi yapılarını barındıran köy.'),(18,'Suberde',8,'antik_yerlesim',NULL,1150,'Neolitik kazı alanı','Suğla Gölü çevresinde, Neolitik döneme tarihlenen yerleşim.'),(19,'Çavuşçu',9,'koy',NULL,1050,'Çavuşçu Gölü kıyısı','Ilgın\'a bağlı, göl kenarındaki tarım ve balıkçılık köyü.'),(20,'Bulduk',12,'koy',NULL,950,'Tuz Gölü\'ne yakın bozkır köyü','Cihanbeyli\'ye bağlı, geniş bozkır arazisinde kurulu yerleşim.'),(21,'Yeniceoba',12,'belde',NULL,950,'Tarım ve hayvancılık merkezi','Cihanbeyli\'nin en büyük beldelerinden.'),(22,'Zincirlikuyu',11,'koy',NULL,920,'Kulu\'nun yurt dışı göç geleneği','Kulu\'ya bağlı, Avrupa\'ya işçi göçüyle tanınan köylerden.'),(23,'Ortakaraören',8,'belde',NULL,1250,'Toros eteği bağ ve bahçeleri','Seydişehir\'e bağlı, meyveciliğiyle bilinen belde.'),(24,'Yalıhüyük',31,'mahalle',NULL,1350,'Türkiye\'nin en küçük ilçe merkezlerinden','Adını üzerine kurulduğu höyükten alan, çok küçük nüfuslu ilçe merkezi.'),(25,'Taşkent Merkez',23,'mahalle',NULL,1600,'Konya\'nın en yüksek rakımlı ilçe merkezlerinden','Toroslar\'ın yamacında, yüksek rakımıyla dikkat çeken yerleşim.'),(26,'Aydoğmuş',19,'belde',NULL,1200,'Göksu vadisi','Hadim\'e bağlı, vadi tabanında meyvecilik yapılan belde.'),(27,'Akkise',29,'belde',NULL,1200,'Akören\'in tarihi kasabası','Toros eteklerinde, bağcılık geleneği olan yerleşim.'),(28,'Turgut',16,'belde',NULL,1000,'Yunak\'ın en büyük beldesi','Tahıl tarımının yoğun olduğu düzlükte kurulu yerleşim.');
/*!40000 ALTER TABLE `yerlesim` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yoresel_agiz`
--

DROP TABLE IF EXISTS `yoresel_agiz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `yoresel_agiz` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `kelime` varchar(60) COLLATE utf8mb4_turkish_ci NOT NULL,
  `anlam` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `ornek_cumle` varchar(255) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_kelime` (`kelime`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Konya ağzına özgü kelimeler ve anlamları';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yoresel_agiz`
--

LOCK TABLES `yoresel_agiz` WRITE;
/*!40000 ALTER TABLE `yoresel_agiz` DISABLE KEYS */;
INSERT INTO `yoresel_agiz` VALUES (1,'cücük','Civciv','Tavuk cücüklerini kümese soktu.'),(2,'ırbık','İbrik, su kabı','Şu ırbığı doldur da getir.'),(3,'harar','Kıldan dokunmuş büyük çuval','Bulguru harara doldurduk.'),(4,'hışır','Olgunlaşmamış, tatsız kavun','Bu kavun hışır çıktı.'),(5,'gıdik','Oğlak','Gıdikler ağıla girdi.'),(6,'belemek','Bebeği kundaklamak','Çocuğu güzelce beledi.'),(7,'avara','Boşuna, işe yaramaz','Avara işlerle uğraşma.'),(8,'eşkere','Açıkça, aleni','Eşkere söyledi, gizlemedi.'),(9,'essah','Gerçekten, sahiden','Essah mı söylüyorsun?'),(10,'ellam','Herhâlde, galiba','Ellam yolda kalmıştır.'),(11,'gaari','Artık','Gaari yeter, kalkalım.'),(12,'yazı','Kır, ova, şehir dışı','Davarı yazıya sürdüler.'),(13,'dam','Ev, üstü kapalı yer','Damın önünde oturuyorlar.'),(14,'göynümek','Meyvenin olgunlaşması','Kayısılar göynümüş.'),(15,'keleş','Yakışıklı, güzel','Keleş bir çocuk olmuş.'),(16,'peşkir','Havlu, silecek bez','Peşkiri getir de elimi kurulayayım.'),(17,'sini','Büyük yuvarlak tepsi','Siniyi ortaya koyup çevresine oturdular.'),(18,'zıbarmak','Derin uykuya dalmak','Akşamdan zıbarmış, kalkmadı.'),(19,'cıncık','Cam, cam parçası','Cıncıklar kırılmasın.'),(20,'çıtlık','Menengiç meyvesi','Çıtlık toplamaya gittik.'),(21,'davar','Koyun ve keçi sürüsü','Davarı sabah erken çıkardı.'),(22,'yumak','Yıkamak','Ellerini yumadan sofraya oturma.'),(23,'mahna','Bahane','Her işe bir mahna buluyor.'),(24,'nacak','Küçük balta','Nacakla odun kırdı.'),(25,'ödünç','Emanet olarak alınan','Komşudan ödünç bulgur aldık.'),(26,'zerzevat','Sebze','Pazardan zerzevat aldım.'),(27,'anadut','Harmanda saman atmaya yarayan ahşap dirgen','Anadutla samanı savurdu.'),(28,'seyrek','Aralıklı, sık olmayan','Seyrek ekmiş, verim düşük olur.'),(29,'tike','Küçük parça, lokma','Bir tike ekmek ver.'),(30,'cascavlak','Bomboş, çırılçıplak','Ağaçlar cascavlak kalmış.');
/*!40000 ALTER TABLE `yoresel_agiz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `konya_db`
--

USE `konya_db`;

--
-- Final view structure for view `v_cografi_isaretli`
--

/*!50001 DROP VIEW IF EXISTS `v_cografi_isaretli`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_cografi_isaretli` AS select 'yemek' AS `urun_tipi`,`y`.`ad` AS `urun_adi`,`y`.`tescil_yili` AS `tescil_yili`,`y`.`aciklama` AS `aciklama` from `yemek` `y` where (`y`.`cografi_isaret` = true) union all select 'tarim_urunu' AS `tarim_urunu`,`t`.`ad` AS `ad`,NULL AS `NULL`,`t`.`aciklama` AS `aciklama` from `tarim_urun` `t` where (`t`.`turkiye_siralamasi` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_cografi_olusum_detay`
--

/*!50001 DROP VIEW IF EXISTS `v_cografi_olusum_detay`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_cografi_olusum_detay` AS select `c`.`id` AS `id`,`c`.`ad` AS `olusum_adi`,`c`.`tur` AS `olusum_turu`,`i`.`ad` AS `ilce_adi`,`c`.`yukseklik_m` AS `yukseklik_m`,`c`.`alan_km2` AS `alan_km2`,`c`.`uzunluk_km` AS `uzunluk_km`,`c`.`derinlik_m` AS `derinlik_m`,`c`.`koruma_statusu` AS `koruma_statusu`,(case when (`c`.`koruma_statusu` is not null) then 'evet' else 'hayır' end) AS `korunan_alan_mi`,`c`.`aciklama` AS `aciklama` from (`cografi_olusum` `c` left join `ilce` `i` on((`i`.`id` = `c`.`ilce_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_el_sanati_detay`
--

/*!50001 DROP VIEW IF EXISTS `v_el_sanati_detay`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_el_sanati_detay` AS select `es`.`id` AS `id`,`es`.`ad` AS `sanat_adi`,`i`.`ad` AS `ilce_adi`,`es`.`malzeme` AS `malzeme`,`es`.`durum` AS `durum`,(case `es`.`durum` when 'yasiyor' then 'Hâlâ icra ediliyor' when 'kaybolmak_uzere' then 'Kaybolma tehlikesi altında' when 'kayboldu' then 'Artık icra edilmiyor' end) AS `durum_aciklama`,`es`.`aciklama` AS `aciklama` from (`el_sanati` `es` left join `ilce` `i` on((`i`.`id` = `es`.`ilce_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_etkinlik_takvimi`
--

/*!50001 DROP VIEW IF EXISTS `v_etkinlik_takvimi`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_etkinlik_takvimi` AS select `e`.`id` AS `id`,`e`.`ad` AS `etkinlik_adi`,`e`.`tur` AS `etkinlik_turu`,`i`.`ad` AS `ilce_adi`,`e`.`baslangic_ay` AS `baslangic_ay`,`e`.`bitis_ay` AS `bitis_ay`,elt(`e`.`baslangic_ay`,'Ocak','Şubat','Mart','Nisan','Mayıs','Haziran','Temmuz','Ağustos','Eylül','Ekim','Kasım','Aralık') AS `baslangic_ay_adi`,elt(`e`.`bitis_ay`,'Ocak','Şubat','Mart','Nisan','Mayıs','Haziran','Temmuz','Ağustos','Eylül','Ekim','Kasım','Aralık') AS `bitis_ay_adi`,`e`.`periyot` AS `periyot`,`e`.`ilk_yil` AS `ilk_yil`,`e`.`aciklama` AS `aciklama` from (`etkinlik` `e` left join `ilce` `i` on((`i`.`id` = `e`.`ilce_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_genel_arama`
--

/*!50001 DROP VIEW IF EXISTS `v_genel_arama`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_genel_arama` AS select 'yemek' AS `varlik_turu`,`y`.`id` AS `kayit_id`,`y`.`ad` AS `ad`,`yk`.`ad` AS `alt_tur`,NULL AS `ilce_adi`,`y`.`aciklama` AS `aciklama` from (`yemek` `y` left join `yemek_kategori` `yk` on((`yk`.`id` = `y`.`kategori_id`))) union all select 'turistik_yer' AS `turistik_yer`,`t`.`id` AS `id`,`t`.`ad` AS `ad`,`t`.`tur` AS `tur`,`i`.`ad` AS `ad`,`t`.`aciklama` AS `aciklama` from (`turistik_yer` `t` join `ilce` `i` on((`i`.`id` = `t`.`ilce_id`))) union all select 'cografi_olusum' AS `cografi_olusum`,`c`.`id` AS `id`,`c`.`ad` AS `ad`,`c`.`tur` AS `tur`,`i`.`ad` AS `ad`,`c`.`aciklama` AS `aciklama` from (`cografi_olusum` `c` left join `ilce` `i` on((`i`.`id` = `c`.`ilce_id`))) union all select 'sahsiyet' AS `sahsiyet`,`s`.`id` AS `id`,`s`.`ad` AS `ad`,`s`.`alan` AS `alan`,`i`.`ad` AS `ad`,`s`.`aciklama` AS `aciklama` from (`sahsiyet` `s` left join `ilce` `i` on((`i`.`id` = `s`.`ilce_id`))) union all select 'ilce' AS `ilce`,`i`.`id` AS `id`,`i`.`ad` AS `ad`,`i`.`tur` AS `tur`,`i`.`ad` AS `ad`,`i`.`aciklama` AS `aciklama` from `ilce` `i` union all select 'el_sanati' AS `el_sanati`,`es`.`id` AS `id`,`es`.`ad` AS `ad`,`es`.`durum` AS `durum`,`i`.`ad` AS `ad`,`es`.`aciklama` AS `aciklama` from (`el_sanati` `es` left join `ilce` `i` on((`i`.`id` = `es`.`ilce_id`))) union all select 'etkinlik' AS `etkinlik`,`e`.`id` AS `id`,`e`.`ad` AS `ad`,`e`.`tur` AS `tur`,`i`.`ad` AS `ad`,`e`.`aciklama` AS `aciklama` from (`etkinlik` `e` left join `ilce` `i` on((`i`.`id` = `e`.`ilce_id`))) union all select 'yerlesim' AS `yerlesim`,`ye`.`id` AS `id`,`ye`.`ad` AS `ad`,`ye`.`tur` AS `tur`,`i`.`ad` AS `ad`,`ye`.`aciklama` AS `aciklama` from (`yerlesim` `ye` join `ilce` `i` on((`i`.`id` = `ye`.`ilce_id`))) union all select 'restoran' AS `restoran`,`r`.`id` AS `id`,`r`.`ad` AS `ad`,`r`.`mutfak_turu` AS `mutfak_turu`,`i`.`ad` AS `ad`,`r`.`aciklama` AS `aciklama` from (`restoran` `r` left join `ilce` `i` on((`i`.`id` = `r`.`ilce_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_ilce_ozet`
--

/*!50001 DROP VIEW IF EXISTS `v_ilce_ozet`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_ilce_ozet` AS select `i`.`id` AS `ilce_id`,`i`.`ad` AS `ilce_adi`,`i`.`tur` AS `ilce_turu`,`i`.`nufus` AS `nufus`,`i`.`yuzolcumu_km2` AS `yuzolcumu_km2`,`i`.`rakim_m` AS `rakim_m`,`i`.`merkeze_uzaklik_km` AS `merkeze_uzaklik_km`,`i`.`ilce_olus_yili` AS `ilce_olus_yili`,round((`i`.`nufus` / nullif(`i`.`yuzolcumu_km2`,0)),1) AS `nufus_yogunlugu_km2`,(select count(0) from `yemek_ilce` `yi` where (`yi`.`ilce_id` = `i`.`id`)) AS `meshur_yemek_sayisi`,(select count(0) from `turistik_yer` `t` where (`t`.`ilce_id` = `i`.`id`)) AS `turistik_yer_sayisi`,(select count(0) from `cografi_olusum` `c` where (`c`.`ilce_id` = `i`.`id`)) AS `cografi_olusum_sayisi`,(select count(0) from `sahsiyet` `s` where (`s`.`ilce_id` = `i`.`id`)) AS `sahsiyet_sayisi`,(select count(0) from `el_sanati` `e` where (`e`.`ilce_id` = `i`.`id`)) AS `el_sanati_sayisi`,(select count(0) from `etkinlik` `ek` where (`ek`.`ilce_id` = `i`.`id`)) AS `etkinlik_sayisi`,(select group_concat(`y`.`ad` order by `y`.`ad` ASC separator ', ') from (`yemek_ilce` `yi` join `yemek` `y` on((`y`.`id` = `yi`.`yemek_id`))) where ((`yi`.`ilce_id` = `i`.`id`) and (`yi`.`meshurluk` = 'kaynak'))) AS `ilceye_ozgu_yemekler`,`i`.`aciklama` AS `aciklama` from `ilce` `i` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_restoran_detay`
--

/*!50001 DROP VIEW IF EXISTS `v_restoran_detay`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_restoran_detay` AS select `r`.`id` AS `id`,`r`.`ad` AS `restoran_adi`,`i`.`ad` AS `ilce_adi`,`r`.`mutfak_turu` AS `mutfak_turu`,`r`.`meshur_yemek` AS `meshur_yemek`,`r`.`kurulus_yili` AS `kurulus_yili`,`r`.`fiyat_araligi` AS `fiyat_araligi`,`r`.`puan` AS `puan`,`r`.`adres_tarif` AS `adres_tarif`,`r`.`aciklama` AS `aciklama` from (`restoran` `r` left join `ilce` `i` on((`i`.`id` = `r`.`ilce_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_sahsiyet_detay`
--

/*!50001 DROP VIEW IF EXISTS `v_sahsiyet_detay`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_sahsiyet_detay` AS select `s`.`id` AS `id`,`s`.`ad` AS `sahsiyet_adi`,`s`.`lakap` AS `lakap`,`s`.`alan` AS `alan`,`s`.`dogum_yili` AS `dogum_yili`,`s`.`olum_yili` AS `olum_yili`,(case when ((`s`.`dogum_yili` is not null) and (`s`.`olum_yili` is not null)) then (`s`.`olum_yili` - `s`.`dogum_yili`) end) AS `yasadigi_yil_sayisi`,`i`.`ad` AS `iliskili_ilce`,`s`.`konya_baglantisi` AS `konya_baglantisi`,(select count(0) from `sahsiyet_eser` `e` where (`e`.`sahsiyet_id` = `s`.`id`)) AS `eser_sayisi`,(select group_concat(`e`.`eser_adi` order by `e`.`eser_adi` ASC separator ', ') from `sahsiyet_eser` `e` where (`e`.`sahsiyet_id` = `s`.`id`)) AS `eserleri`,`s`.`aciklama` AS `aciklama` from (`sahsiyet` `s` left join `ilce` `i` on((`i`.`id` = `s`.`ilce_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_tablo_rehberi`
--

/*!50001 DROP VIEW IF EXISTS `v_tablo_rehberi`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_tablo_rehberi` AS select `information_schema`.`t`.`TABLE_NAME` AS `tablo_adi`,`information_schema`.`t`.`TABLE_COMMENT` AS `aciklama`,`information_schema`.`t`.`TABLE_ROWS` AS `yaklasik_satir_sayisi` from `information_schema`.`TABLES` `t` where ((`information_schema`.`t`.`TABLE_SCHEMA` = 'konya_db') and (`information_schema`.`t`.`TABLE_TYPE` = 'BASE TABLE')) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_tarim_uretim_detay`
--

/*!50001 DROP VIEW IF EXISTS `v_tarim_uretim_detay`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_tarim_uretim_detay` AS select `tu`.`ad` AS `urun_adi`,`tu`.`tur` AS `urun_turu`,`tu`.`turkiye_siralamasi` AS `turkiye_siralamasi`,`tur`.`yil` AS `yil`,`tur`.`uretim_ton` AS `uretim_ton`,`tur`.`ekilen_alan_dekar` AS `ekilen_alan_dekar`,round(((`tur`.`uretim_ton` * 1000) / nullif(`tur`.`ekilen_alan_dekar`,0)),2) AS `dekar_basina_verim_kg` from (`tarim_urun` `tu` left join `tarim_uretim` `tur` on((`tur`.`urun_id` = `tu`.`id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_turistik_yer_detay`
--

/*!50001 DROP VIEW IF EXISTS `v_turistik_yer_detay`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_turistik_yer_detay` AS select `t`.`id` AS `id`,`t`.`ad` AS `yer_adi`,`t`.`tur` AS `yer_turu`,`i`.`ad` AS `ilce_adi`,`d`.`ad` AS `donem`,`d`.`baslangic_yil` AS `donem_baslangic`,`d`.`bitis_yil` AS `donem_bitis`,`t`.`yapim_yili` AS `yapim_yili`,(case when (`t`.`yapim_yili` < 0) then concat('M.Ö. ',abs(`t`.`yapim_yili`)) else cast(`t`.`yapim_yili` as char charset utf8mb4) end) AS `yapim_yili_metin`,`t`.`yaptiran` AS `yaptiran`,`t`.`mimar` AS `mimar`,`t`.`unesco_durumu` AS `unesco_durumu`,`t`.`ziyarete_acik` AS `ziyarete_acik`,`t`.`ucretli` AS `ucretli`,`t`.`yillik_ziyaretci` AS `yillik_ziyaretci`,`t`.`enlem` AS `enlem`,`t`.`boylam` AS `boylam`,`t`.`aciklama` AS `aciklama` from ((`turistik_yer` `t` join `ilce` `i` on((`i`.`id` = `t`.`ilce_id`))) left join `donem` `d` on((`d`.`id` = `t`.`donem_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_ulasim_detay`
--

/*!50001 DROP VIEW IF EXISTS `v_ulasim_detay`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_ulasim_detay` AS select `ul`.`id` AS `id`,`ul`.`ad` AS `hat_adi`,`ul`.`tur` AS `ulasim_turu`,`i`.`ad` AS `ilce_adi`,`ul`.`acilis_yili` AS `acilis_yili`,`ul`.`aciklama` AS `aciklama` from (`ulasim` `ul` left join `ilce` `i` on((`i`.`id` = `ul`.`ilce_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_universite_detay`
--

/*!50001 DROP VIEW IF EXISTS `v_universite_detay`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_universite_detay` AS select `u`.`id` AS `id`,`u`.`ad` AS `universite_adi`,`u`.`tur` AS `tur`,`u`.`kurulus_yili` AS `kurulus_yili`,`i`.`ad` AS `ilce_adi`,`u`.`ogrenci_sayisi` AS `ogrenci_sayisi`,`u`.`fakulte_sayisi` AS `fakulte_sayisi`,(year(curdate()) - `u`.`kurulus_yili`) AS `kacinci_yilinda`,`u`.`aciklama` AS `aciklama` from (`universite` `u` left join `ilce` `i` on((`i`.`id` = `u`.`ilce_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_veri_eksikleri`
--

/*!50001 DROP VIEW IF EXISTS `v_veri_eksikleri`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_veri_eksikleri` AS select `i`.`ad` AS `ilce_adi`,(select count(0) from `yemek_ilce` `yi` where (`yi`.`ilce_id` = `i`.`id`)) AS `yemek`,(select count(0) from `turistik_yer` `t` where (`t`.`ilce_id` = `i`.`id`)) AS `turistik_yer`,(select count(0) from `yerlesim` `y` where (`y`.`ilce_id` = `i`.`id`)) AS `yerlesim`,(select count(0) from `cografi_olusum` `c` where (`c`.`ilce_id` = `i`.`id`)) AS `cografi_olusum`,(select count(0) from `sahsiyet` `s` where (`s`.`ilce_id` = `i`.`id`)) AS `sahsiyet`,(((((select count(0) from `yemek_ilce` `yi` where (`yi`.`ilce_id` = `i`.`id`)) + (select count(0) from `turistik_yer` `t` where (`t`.`ilce_id` = `i`.`id`))) + (select count(0) from `yerlesim` `y` where (`y`.`ilce_id` = `i`.`id`))) + (select count(0) from `cografi_olusum` `c` where (`c`.`ilce_id` = `i`.`id`))) + (select count(0) from `sahsiyet` `s` where (`s`.`ilce_id` = `i`.`id`))) AS `toplam_kayit` from `ilce` `i` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_yemek_detay`
--

/*!50001 DROP VIEW IF EXISTS `v_yemek_detay`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_yemek_detay` AS select `y`.`id` AS `yemek_id`,`y`.`ad` AS `yemek_adi`,`yk`.`ad` AS `kategori`,`y`.`ana_malzeme` AS `ana_malzeme`,`y`.`pisirme_yontemi` AS `pisirme_yontemi`,`y`.`servis_sicakligi` AS `servis_sicakligi`,`y`.`ogun` AS `ogun`,`y`.`mevsim` AS `mevsim`,`y`.`zorluk` AS `zorluk`,`y`.`vejetaryen` AS `vejetaryen`,`y`.`cografi_isaret` AS `cografi_isaret`,`y`.`tescil_yili` AS `tescil_yili`,`y`.`ort_kalori_porsiyon` AS `ort_kalori_porsiyon`,`y`.`hazirlama_dk` AS `hazirlama_dk`,`y`.`pisirme_dk` AS `pisirme_dk`,(coalesce(`y`.`hazirlama_dk`,0) + coalesce(`y`.`pisirme_dk`,0)) AS `toplam_sure_dk`,`y`.`populerlik` AS `populerlik`,(select `i`.`ad` from (`yemek_ilce` `yi` join `ilce` `i` on((`i`.`id` = `yi`.`ilce_id`))) where ((`yi`.`yemek_id` = `y`.`id`) and (`yi`.`meshurluk` = 'kaynak')) limit 1) AS `kaynak_ilce`,(select group_concat(`i`.`ad` order by `i`.`ad` ASC separator ', ') from (`yemek_ilce` `yi` join `ilce` `i` on((`i`.`id` = `yi`.`ilce_id`))) where (`yi`.`yemek_id` = `y`.`id`)) AS `meshur_oldugu_ilceler`,(select group_concat(`m`.`ad` order by `ym`.`zorunlu` DESC,`m`.`ad` ASC separator ', ') from (`yemek_malzeme` `ym` join `malzeme` `m` on((`m`.`id` = `ym`.`malzeme_id`))) where (`ym`.`yemek_id` = `y`.`id`)) AS `malzemeler`,(select count(0) from `tarif_adim` `ta` where (`ta`.`yemek_id` = `y`.`id`)) AS `tarif_adim_sayisi`,`y`.`aciklama` AS `aciklama` from (`yemek` `y` left join `yemek_kategori` `yk` on((`yk`.`id` = `y`.`kategori_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_yemek_malzeme_liste`
--

/*!50001 DROP VIEW IF EXISTS `v_yemek_malzeme_liste`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_yemek_malzeme_liste` AS select `y`.`id` AS `yemek_id`,`y`.`ad` AS `yemek_adi`,`m`.`id` AS `malzeme_id`,`m`.`ad` AS `malzeme_adi`,`m`.`tur` AS `malzeme_turu`,`m`.`yerel_mi` AS `yerel_urun_mu`,`ym`.`miktar` AS `miktar`,`ym`.`birim` AS `birim`,`ym`.`zorunlu` AS `zorunlu` from ((`yemek_malzeme` `ym` join `yemek` `y` on((`y`.`id` = `ym`.`yemek_id`))) join `malzeme` `m` on((`m`.`id` = `ym`.`malzeme_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_yemek_tarif`
--

/*!50001 DROP VIEW IF EXISTS `v_yemek_tarif`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `v_yemek_tarif` AS select `y`.`id` AS `yemek_id`,`y`.`ad` AS `yemek_adi`,(select group_concat(concat(`ta`.`sira`,'. ',`ta`.`adim`) order by `ta`.`sira` ASC separator ' | ') from `tarif_adim` `ta` where (`ta`.`yemek_id` = `y`.`id`)) AS `tarif`,(select sum(`ta`.`sure_dk`) from `tarif_adim` `ta` where (`ta`.`yemek_id` = `y`.`id`)) AS `tarif_toplam_dk` from `yemek` `y` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-05 13:26:12
