-- Rapordan aktarılmış örnekler; mevcut SQL dökümüyle uyumluluk test edilmedi.

-- Yeni Müşteri Ekleme
DELIMITER //
CREATE PROCEDURE sp_YeniMusteriEkle(
IN p_adres_id INT,
IN p_ad VARCHAR(30),
IN p_soyad VARCHAR(20),
IN p_email VARCHAR(100),
IN p_sifre VARCHAR(50),
IN p_telefon VARCHAR(20)
)
BEGIN
IF EXISTS(SELECT 1 FROM tbl_musteriler WHERE email = p_email) THEN
SELECT 'Bu e-posta adresi ile daha önce kayıt yapılmıştır!' AS HataMesaji;
ELSE
INSERT INTO tbl_musteriler (adres_id, ad, soyad, email, sifre, telefon, kayit_tarihi)
VALUES (p_adres_id, p_ad, p_soyad, p_email, p_sifre, p_telefon, NOW());
SELECT 'Müşteri kaydı başarıyla tamamlandı.' AS BasariMesaji;
END IF;
END //
DELIMITER ;

-- Restoran Menüsüne Yeni Yemek Ekleme
DELIMITER //
CREATE PROCEDURE sp_YeniYemekEkle(
IN p_kategori_id INT,
IN p_restoran_id INT,
IN p_yemek_adi VARCHAR(100),
IN p_detay_aciklama VARCHAR(255),
IN p_fiyat DECIMAL(10,2)
)
BEGIN
IF EXISTS(SELECT 1 FROM tbl_yiyecekler_icecekler WHERE restoran_id = p_restoran_id AND    yemek_adi= p_yemek_adi) THEN
SELECT 'Bu restoranın menüsünde bu isimde bir yemek zaten mevcut!' AS HataMesaji;
ELSE
INSERT INTO tbl_yiyecekler_icecekler (kategori_id, restoran_id, yemek_adi, detay_aciklama, fiyat, aktif_mi, stohta_var_mi)
VALUES (p_kategori_id, p_restoran_id, p_yemek_adi, p_detay_aciklama, p_fiyat, 1, 1);
SELECT 'Yeni yemek menüye başarıyla eklendi.' AS BasariMesaji;
END IF;
END //
DELIMITER ;

-- Yeni Sipariş Oluşturma
DELIMITER //
CREATE PROCEDURE sp_YeniSiparisOlustur(
IN p_musteri_id INT,
IN p_restoran_id INT,
IN p_kuryeler_id INT,
IN p_odeme_id INT,
IN p_toplam_tutar DECIMAL(10,2)
)
BEGIN
DECLARE v_min_tutar DECIMAL(10,2);
SELECT min_sepet_tutari INTO v_min_tutar FROM tbl_restoranlar WHERE restoran_id = p_restoran_id;
IF p_toplam_tutar < v_min_tutar THEN
SELECT 'Sipariş tutarı, restoranın minimum sepet tutarının altındadır!' AS HataMesaji;
ELSE
INSERT INTO tbl_siparisler (musteri_id, restoran_id, kuryeler_id, odeme_id, toplam_tutar, siparis_durumu, siparis_tarihi)
VALUES (p_musteri_id, p_restoran_id, p_kuryeler_id, p_odeme_id, p_toplam_tutar, 'Hazırlanıyor', NOW());
SELECT 'Sipariş başarıyla alındı ve hazırlık sürecine geçildi.' AS BasariMesaji;
END IF;
END //
DELIMITER ;

-- İade Talebi İşleme Alma
DELIMITER //
CREATE PROCEDURE sp_IadeTalebiOlustur(
IN p_siparis_id INT,
IN p_iade_nedeni VARCHAR(255),
IN p_iade_tutari DECIMAL(10,2)
)
BEGIN
IF EXISTS(SELECT 1 FROM tbl_iadeler WHERE siparis_id = p_siparis_id) THEN
SELECT 'Bu sipariş için zaten bir iade süreci başlatılmıştır!' AS HataMesaji;
ELSE
INSERT INTO tbl_iadeler (siparis_id, iade_nedeni, iade_tutari, iade_durumu, talep_tarihi)
VALUES (p_siparis_id, p_iade_nedeni, p_iade_tutari, 'Müşteri Hizmetleri İncelemesinde', NOW());
UPDATE tbl_siparisler SET siparis_durumu = 'İade Talebi' WHERE siparis_id = p_siparis_id;
SELECT 'İade talebiniz başarıyla alınmıştır.' AS BasariMesaji;
END IF;
END //
DELIMITER ;

-- Restorana Yeni Kampanya Tanımlama
DELIMITER //
CREATE PROCEDURE sp_YeniKampanyaTanimla(
IN p_restoran_id INT,
IN p_kampanya_adi VARCHAR(100),
IN p_kampanya_turu VARCHAR(50),
IN p_min_sepet_tutari DECIMAL(10,2),
IN p_indirim_tutari DECIMAL(10,2),
IN p_baslangic_saati TIME,
IN p_bitis_saati TIME
)
BEGIN
IF EXISTS(SELECT 1 FROM tbl_kampanyalar WHERE restoran_id = p_restoran_id AND kampanya_adi = p_kampanya_adi AND aktif_mi = 1) THEN
SELECT 'Bu restorana ait aynı isimde aktif bir kampanya zaten var!' AS HataMesaji;
ELSE
INSERT INTO tbl_kampanyalar (restoran_id, kampanya_adi, kampanya_turu, min_sepet_tutari, indirim_tutari, baslangic_saati, bitis_saati, aktif_mi)
VALUES (p_restoran_id, p_kampanya_adi, p_kampanya_turu, p_min_sepet_tutari, p_indirim_tutari, p_baslangic_saati, p_bitis_saati, 1);
SELECT 'Yeni kampanya sisteme başarıyla tanımlandı.' AS BasariMesaji;
END IF;
END //
DELIMITER ;
