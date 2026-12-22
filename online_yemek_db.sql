-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 04 Haz 2026, 12:47:09
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `online_yemek_db`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_adresler`
--

CREATE TABLE `tbl_adresler` (
  `adres_id` int(11) NOT NULL,
  `yer_id` int(11) DEFAULT NULL,
  `acik_adres` text NOT NULL,
  `adres_basligi` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_adresler`
--

INSERT INTO `tbl_adresler` (`adres_id`, `yer_id`, `acik_adres`, `adres_basligi`) VALUES
(1, 1, 'Tunalı Hilmi Caddesi No:45/A', 'Müşteri Evi'),
(2, 2, 'Atatürk Bulvarı No:120', 'Ana Restoran Şubesi'),
(3, 3, 'Gazi Mahallesi 4. Sokak No:12', 'Müşteri İşyeri');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_favoriler`
--

CREATE TABLE `tbl_favoriler` (
  `favori_id` int(11) NOT NULL,
  `musteri_id` int(11) DEFAULT NULL,
  `restoran_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_favoriler`
--

INSERT INTO `tbl_favoriler` (`favori_id`, `musteri_id`, `restoran_id`) VALUES
(1, 1, 1),
(2, 2, 2);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_iller_ilceler`
--

CREATE TABLE `tbl_iller_ilceler` (
  `yer_id` int(11) NOT NULL,
  `sehir_adi` varchar(50) NOT NULL,
  `ilce_adi` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_iller_ilceler`
--

INSERT INTO `tbl_iller_ilceler` (`yer_id`, `sehir_adi`, `ilce_adi`) VALUES
(1, 'Ankara', 'Çankaya'),
(2, 'Ankara', 'Kızılay'),
(3, 'Ankara', 'Yenimahalle');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_kampanyalar`
--

CREATE TABLE `tbl_kampanyalar` (
  `kampanya_id` int(11) NOT NULL,
  `restoran_id` int(11) DEFAULT NULL,
  `kampanya_adi` varchar(100) NOT NULL,
  `kampanya_turu` varchar(50) NOT NULL,
  `min_sepet_tutari` decimal(10,2) DEFAULT 0.00,
  `indirim_tutari` decimal(10,2) NOT NULL,
  `baslangic_saati` time DEFAULT '00:00:00',
  `bitis_saati` time DEFAULT '23:59:59',
  `aktif_mi` bit(1) DEFAULT b'1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_kampanyalar`
--

INSERT INTO `tbl_kampanyalar` (`kampanya_id`, `restoran_id`, `kampanya_adi`, `kampanya_turu`, `min_sepet_tutari`, `indirim_tutari`, `baslangic_saati`, `bitis_saati`, `aktif_mi`) VALUES
(1, 1, '300 TL ve Üzeri Kebap Siparişine 50 TL İndirim!', 'Sepet Limiti', 300.00, 50.00, '00:00:00', '23:59:59', b'1'),
(2, 1, 'Mutlu Saatler: 12:00 - 14:00 Arası Siparişe 30 TL İndirim!', 'Zaman Kisiti', 0.00, 30.00, '12:00:00', '14:00:00', b'1'),
(3, 2, 'Akşam Tatlısı Kampanyası: 20:00 - 22:00 Arası 40 TL İndirim!', 'Zaman Kisiti', 0.00, 40.00, '20:00:00', '22:00:00', b'1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_kategoriler`
--

CREATE TABLE `tbl_kategoriler` (
  `kategori_id` int(11) NOT NULL,
  `kategori_adi` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_kategoriler`
--

INSERT INTO `tbl_kategoriler` (`kategori_id`, `kategori_adi`) VALUES
(1, 'Anadolu Kebapları'),
(2, 'Tatlılar'),
(3, 'İçecekler');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_kuryeler`
--

CREATE TABLE `tbl_kuryeler` (
  `kuryeler_id` int(11) NOT NULL,
  `ad` varchar(50) NOT NULL,
  `soyad` varchar(50) NOT NULL,
  `telefon` varchar(11) NOT NULL,
  `tasit_turu` varchar(20) DEFAULT NULL,
  `aktif_mi` bit(1) DEFAULT b'1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_kuryeler`
--

INSERT INTO `tbl_kuryeler` (`kuryeler_id`, `ad`, `soyad`, `telefon`, `tasit_turu`, `aktif_mi`) VALUES
(1, 'Ahmet', 'Yurt', '05551112233', 'Motorsiklet', b'1'),
(2, 'Can', 'Demir', '05552223344', 'Elektrikli Bisiklet', b'1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_menuler`
--

CREATE TABLE `tbl_menuler` (
  `menu_id` int(11) NOT NULL,
  `restoran_id` int(11) DEFAULT NULL,
  `menu_adi` varchar(100) NOT NULL,
  `indirimli_fiyat` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_menuler`
--

INSERT INTO `tbl_menuler` (`menu_id`, `restoran_id`, `menu_adi`, `indirimli_fiyat`) VALUES
(1, 1, 'Doyurucu Kebap Menüsü (Adana + Ayran)', 270.00);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_musteriler`
--

CREATE TABLE `tbl_musteriler` (
  `musteri_id` int(11) NOT NULL,
  `adres_id` int(11) DEFAULT NULL,
  `ad` varchar(50) NOT NULL,
  `soyad` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `sifre` varchar(64) NOT NULL,
  `telefon` varchar(11) NOT NULL,
  `kayit_tarihi` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_musteriler`
--

INSERT INTO `tbl_musteriler` (`musteri_id`, `adres_id`, `ad`, `soyad`, `email`, `sifre`, `telefon`, `kayit_tarihi`) VALUES
(1, 1, 'Melis', 'Yılmaz', 'melis@gmail.com', 'e10adc3949ba59abbe56e057f20f883e', '05321112233', '2026-06-03 23:30:11'),
(2, 3, 'Burak', 'Kaya', 'burak@gmail.com', 'c33367701511b4f6020ec61ded352059', '05442223344', '2026-06-03 23:30:11');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_odeme_yontemleri`
--

CREATE TABLE `tbl_odeme_yontemleri` (
  `odeme_id` int(11) NOT NULL,
  `yontem_adi` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_odeme_yontemleri`
--

INSERT INTO `tbl_odeme_yontemleri` (`odeme_id`, `yontem_adi`) VALUES
(1, 'Online Kredi Kartı'),
(2, 'Kapıda Nakit'),
(3, 'Yemek Kartı (Sodexo/Multinet)');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_restoranlar`
--

CREATE TABLE `tbl_restoranlar` (
  `restoran_id` int(11) NOT NULL,
  `adres_id` int(11) DEFAULT NULL,
  `restoran_adi` varchar(100) NOT NULL,
  `min_sepet_tutari` decimal(10,2) DEFAULT 0.00,
  `puan` float DEFAULT 5,
  `aktif_mi` bit(1) DEFAULT b'1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_restoranlar`
--

INSERT INTO `tbl_restoranlar` (`restoran_id`, `adres_id`, `restoran_adi`, `min_sepet_tutari`, `puan`, `aktif_mi`) VALUES
(1, 2, 'Anadolu Kebap & Lahmacun', 150.00, 4.8, b'1'),
(2, 2, 'Gaziantep Baklava Sarayı', 200.00, 4.9, b'1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_sepet`
--

CREATE TABLE `tbl_sepet` (
  `sepet_id` int(11) NOT NULL,
  `musteri_id` int(11) DEFAULT NULL,
  `yemek_id` int(11) DEFAULT NULL,
  `adet` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_sepet`
--

INSERT INTO `tbl_sepet` (`sepet_id`, `musteri_id`, `yemek_id`, `adet`) VALUES
(1, 1, 4, 2);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_siparisler`
--

CREATE TABLE `tbl_siparisler` (
  `siparis_id` int(11) NOT NULL,
  `musteri_id` int(11) DEFAULT NULL,
  `restoran_id` int(11) DEFAULT NULL,
  `kuryeler_id` int(11) DEFAULT NULL,
  `odeme_id` int(11) DEFAULT NULL,
  `toplam_tutar` decimal(10,2) NOT NULL,
  `siparis_durumu` varchar(30) DEFAULT 'Alındı',
  `siparis_tarihi` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_siparisler`
--

INSERT INTO `tbl_siparisler` (`siparis_id`, `musteri_id`, `restoran_id`, `kuryeler_id`, `odeme_id`, `toplam_tutar`, `siparis_durumu`, `siparis_tarihi`) VALUES
(1, 1, 1, 1, 1, 320.00, 'Teslim Edildi', '2026-06-03 23:30:11'),
(2, 2, 2, 2, 2, 150.00, 'Kuryede', '2026-06-03 23:30:11');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_siparis_detay`
--

CREATE TABLE `tbl_siparis_detay` (
  `detay_id` int(11) NOT NULL,
  `siparis_id` int(11) DEFAULT NULL,
  `yemek_id` int(11) DEFAULT NULL,
  `adet` int(11) NOT NULL,
  `birim_fiyat` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_siparis_detay`
--

INSERT INTO `tbl_siparis_detay` (`detay_id`, `siparis_id`, `yemek_id`, `adet`, `birim_fiyat`) VALUES
(1, 1, 1, 1, 260.00),
(2, 1, 2, 1, 60.00),
(3, 2, 3, 1, 150.00);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_yemekler`
--

CREATE TABLE `tbl_yemekler` (
  `yemek_id` int(11) NOT NULL,
  `kategori_id` int(11) DEFAULT NULL,
  `restoran_id` int(11) DEFAULT NULL,
  `yemek_adi` varchar(100) NOT NULL,
  `detay_aciklama` text DEFAULT NULL,
  `fiyat` decimal(10,2) NOT NULL,
  `aktif_mi` bit(1) DEFAULT b'1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_yemekler`
--

INSERT INTO `tbl_yemekler` (`yemek_id`, `kategori_id`, `restoran_id`, `yemek_adi`, `detay_aciklama`, `fiyat`, `aktif_mi`) VALUES
(1, 1, 1, 'Adana Kebabı', 'Zırh kıyması, sumaklı soğan ve közlenmiş biber ile', 260.00, b'1'),
(2, 1, 1, 'Lahmacun', 'Çıtır çıtır Antep usulü bol malzeme', 60.00, b'1'),
(3, 2, 2, 'Fıstıklı Baklava', 'Gaziantepten günlük gelen taze baklava (4 adet)', 150.00, b'1'),
(4, 3, 1, 'Ev Yapımı Ayran', 'Bol köpüklü soğuk yayık ayranı', 35.00, b'1');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_yoneticiler`
--

CREATE TABLE `tbl_yoneticiler` (
  `admin_id` int(11) NOT NULL,
  `kullanici_adi` varchar(50) NOT NULL,
  `sifre` varchar(64) NOT NULL,
  `yetki_seviyesi` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_yoneticiler`
--

INSERT INTO `tbl_yoneticiler` (`admin_id`, `kullanici_adi`, `sifre`, `yetki_seviyesi`) VALUES
(1, 'admin_melis', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 5);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `tbl_yorumlar`
--

CREATE TABLE `tbl_yorumlar` (
  `yorum_id` int(11) NOT NULL,
  `musteri_id` int(11) DEFAULT NULL,
  `restoran_id` int(11) DEFAULT NULL,
  `yorum_metni` text DEFAULT NULL,
  `hizmet_puani` int(11) DEFAULT NULL,
  `lezzet_puani` int(11) DEFAULT NULL,
  `tarih` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `tbl_yorumlar`
--

INSERT INTO `tbl_yorumlar` (`yorum_id`, `musteri_id`, `restoran_id`, `yorum_metni`, `hizmet_puani`, `lezzet_puani`, `tarih`) VALUES
(1, 1, 1, 'Kebap harikaydı, kurye Ahmet Bey çok hızlı getirdi. Teşekkürler!', 5, 5, '2026-06-03 23:30:11');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `tbl_adresler`
--
ALTER TABLE `tbl_adresler`
  ADD PRIMARY KEY (`adres_id`),
  ADD KEY `yer_id` (`yer_id`);

--
-- Tablo için indeksler `tbl_favoriler`
--
ALTER TABLE `tbl_favoriler`
  ADD PRIMARY KEY (`favori_id`),
  ADD KEY `musteri_id` (`musteri_id`),
  ADD KEY `restoran_id` (`restoran_id`);

--
-- Tablo için indeksler `tbl_iller_ilceler`
--
ALTER TABLE `tbl_iller_ilceler`
  ADD PRIMARY KEY (`yer_id`);

--
-- Tablo için indeksler `tbl_kampanyalar`
--
ALTER TABLE `tbl_kampanyalar`
  ADD PRIMARY KEY (`kampanya_id`),
  ADD KEY `restoran_id` (`restoran_id`);

--
-- Tablo için indeksler `tbl_kategoriler`
--
ALTER TABLE `tbl_kategoriler`
  ADD PRIMARY KEY (`kategori_id`);

--
-- Tablo için indeksler `tbl_kuryeler`
--
ALTER TABLE `tbl_kuryeler`
  ADD PRIMARY KEY (`kuryeler_id`);

--
-- Tablo için indeksler `tbl_menuler`
--
ALTER TABLE `tbl_menuler`
  ADD PRIMARY KEY (`menu_id`),
  ADD KEY `restoran_id` (`restoran_id`);

--
-- Tablo için indeksler `tbl_musteriler`
--
ALTER TABLE `tbl_musteriler`
  ADD PRIMARY KEY (`musteri_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `adres_id` (`adres_id`);

--
-- Tablo için indeksler `tbl_odeme_yontemleri`
--
ALTER TABLE `tbl_odeme_yontemleri`
  ADD PRIMARY KEY (`odeme_id`);

--
-- Tablo için indeksler `tbl_restoranlar`
--
ALTER TABLE `tbl_restoranlar`
  ADD PRIMARY KEY (`restoran_id`),
  ADD KEY `adres_id` (`adres_id`);

--
-- Tablo için indeksler `tbl_sepet`
--
ALTER TABLE `tbl_sepet`
  ADD PRIMARY KEY (`sepet_id`),
  ADD KEY `musteri_id` (`musteri_id`),
  ADD KEY `yemek_id` (`yemek_id`);

--
-- Tablo için indeksler `tbl_siparisler`
--
ALTER TABLE `tbl_siparisler`
  ADD PRIMARY KEY (`siparis_id`),
  ADD KEY `musteri_id` (`musteri_id`),
  ADD KEY `restoran_id` (`restoran_id`),
  ADD KEY `kuryeler_id` (`kuryeler_id`),
  ADD KEY `odeme_id` (`odeme_id`);

--
-- Tablo için indeksler `tbl_siparis_detay`
--
ALTER TABLE `tbl_siparis_detay`
  ADD PRIMARY KEY (`detay_id`),
  ADD KEY `siparis_id` (`siparis_id`),
  ADD KEY `yemek_id` (`yemek_id`);

--
-- Tablo için indeksler `tbl_yemekler`
--
ALTER TABLE `tbl_yemekler`
  ADD PRIMARY KEY (`yemek_id`),
  ADD KEY `kategori_id` (`kategori_id`),
  ADD KEY `restoran_id` (`restoran_id`);

--
-- Tablo için indeksler `tbl_yoneticiler`
--
ALTER TABLE `tbl_yoneticiler`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `kullanici_adi` (`kullanici_adi`);

--
-- Tablo için indeksler `tbl_yorumlar`
--
ALTER TABLE `tbl_yorumlar`
  ADD PRIMARY KEY (`yorum_id`),
  ADD KEY `musteri_id` (`musteri_id`),
  ADD KEY `restoran_id` (`restoran_id`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `tbl_adresler`
--
ALTER TABLE `tbl_adresler`
  MODIFY `adres_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_favoriler`
--
ALTER TABLE `tbl_favoriler`
  MODIFY `favori_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_iller_ilceler`
--
ALTER TABLE `tbl_iller_ilceler`
  MODIFY `yer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_kampanyalar`
--
ALTER TABLE `tbl_kampanyalar`
  MODIFY `kampanya_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_kategoriler`
--
ALTER TABLE `tbl_kategoriler`
  MODIFY `kategori_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_kuryeler`
--
ALTER TABLE `tbl_kuryeler`
  MODIFY `kuryeler_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_menuler`
--
ALTER TABLE `tbl_menuler`
  MODIFY `menu_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_musteriler`
--
ALTER TABLE `tbl_musteriler`
  MODIFY `musteri_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_odeme_yontemleri`
--
ALTER TABLE `tbl_odeme_yontemleri`
  MODIFY `odeme_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_restoranlar`
--
ALTER TABLE `tbl_restoranlar`
  MODIFY `restoran_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_sepet`
--
ALTER TABLE `tbl_sepet`
  MODIFY `sepet_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_siparisler`
--
ALTER TABLE `tbl_siparisler`
  MODIFY `siparis_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_siparis_detay`
--
ALTER TABLE `tbl_siparis_detay`
  MODIFY `detay_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_yemekler`
--
ALTER TABLE `tbl_yemekler`
  MODIFY `yemek_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_yoneticiler`
--
ALTER TABLE `tbl_yoneticiler`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `tbl_yorumlar`
--
ALTER TABLE `tbl_yorumlar`
  MODIFY `yorum_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `tbl_adresler`
--
ALTER TABLE `tbl_adresler`
  ADD CONSTRAINT `tbl_adresler_ibfk_1` FOREIGN KEY (`yer_id`) REFERENCES `tbl_iller_ilceler` (`yer_id`);

--
-- Tablo kısıtlamaları `tbl_favoriler`
--
ALTER TABLE `tbl_favoriler`
  ADD CONSTRAINT `tbl_favoriler_ibfk_1` FOREIGN KEY (`musteri_id`) REFERENCES `tbl_musteriler` (`musteri_id`),
  ADD CONSTRAINT `tbl_favoriler_ibfk_2` FOREIGN KEY (`restoran_id`) REFERENCES `tbl_restoranlar` (`restoran_id`);

--
-- Tablo kısıtlamaları `tbl_kampanyalar`
--
ALTER TABLE `tbl_kampanyalar`
  ADD CONSTRAINT `tbl_kampanyalar_ibfk_1` FOREIGN KEY (`restoran_id`) REFERENCES `tbl_restoranlar` (`restoran_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Tablo kısıtlamaları `tbl_menuler`
--
ALTER TABLE `tbl_menuler`
  ADD CONSTRAINT `tbl_menuler_ibfk_1` FOREIGN KEY (`restoran_id`) REFERENCES `tbl_restoranlar` (`restoran_id`);

--
-- Tablo kısıtlamaları `tbl_musteriler`
--
ALTER TABLE `tbl_musteriler`
  ADD CONSTRAINT `tbl_musteriler_ibfk_1` FOREIGN KEY (`adres_id`) REFERENCES `tbl_adresler` (`adres_id`);

--
-- Tablo kısıtlamaları `tbl_restoranlar`
--
ALTER TABLE `tbl_restoranlar`
  ADD CONSTRAINT `tbl_restoranlar_ibfk_1` FOREIGN KEY (`adres_id`) REFERENCES `tbl_adresler` (`adres_id`);

--
-- Tablo kısıtlamaları `tbl_sepet`
--
ALTER TABLE `tbl_sepet`
  ADD CONSTRAINT `tbl_sepet_ibfk_1` FOREIGN KEY (`musteri_id`) REFERENCES `tbl_musteriler` (`musteri_id`),
  ADD CONSTRAINT `tbl_sepet_ibfk_2` FOREIGN KEY (`yemek_id`) REFERENCES `tbl_yemekler` (`yemek_id`);

--
-- Tablo kısıtlamaları `tbl_siparisler`
--
ALTER TABLE `tbl_siparisler`
  ADD CONSTRAINT `tbl_siparisler_ibfk_1` FOREIGN KEY (`musteri_id`) REFERENCES `tbl_musteriler` (`musteri_id`),
  ADD CONSTRAINT `tbl_siparisler_ibfk_2` FOREIGN KEY (`restoran_id`) REFERENCES `tbl_restoranlar` (`restoran_id`),
  ADD CONSTRAINT `tbl_siparisler_ibfk_3` FOREIGN KEY (`kuryeler_id`) REFERENCES `tbl_kuryeler` (`kuryeler_id`),
  ADD CONSTRAINT `tbl_siparisler_ibfk_4` FOREIGN KEY (`odeme_id`) REFERENCES `tbl_odeme_yontemleri` (`odeme_id`);

--
-- Tablo kısıtlamaları `tbl_siparis_detay`
--
ALTER TABLE `tbl_siparis_detay`
  ADD CONSTRAINT `tbl_siparis_detay_ibfk_1` FOREIGN KEY (`siparis_id`) REFERENCES `tbl_siparisler` (`siparis_id`),
  ADD CONSTRAINT `tbl_siparis_detay_ibfk_2` FOREIGN KEY (`yemek_id`) REFERENCES `tbl_yemekler` (`yemek_id`);

--
-- Tablo kısıtlamaları `tbl_yemekler`
--
ALTER TABLE `tbl_yemekler`
  ADD CONSTRAINT `tbl_yemekler_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `tbl_kategoriler` (`kategori_id`),
  ADD CONSTRAINT `tbl_yemekler_ibfk_2` FOREIGN KEY (`restoran_id`) REFERENCES `tbl_restoranlar` (`restoran_id`);

--
-- Tablo kısıtlamaları `tbl_yorumlar`
--
ALTER TABLE `tbl_yorumlar`
  ADD CONSTRAINT `tbl_yorumlar_ibfk_1` FOREIGN KEY (`musteri_id`) REFERENCES `tbl_musteriler` (`musteri_id`),
  ADD CONSTRAINT `tbl_yorumlar_ibfk_2` FOREIGN KEY (`restoran_id`) REFERENCES `tbl_restoranlar` (`restoran_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
