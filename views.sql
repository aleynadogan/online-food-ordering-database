-- Rapordan aktarılmış örnekler; mevcut SQL dökümüyle uyumluluk test edilmedi.
CREATE VIEW v_RestoranRaporu AS
SELECT
r.restoran_id,
r.restoran_adi,
r.puan AS restoran_puani,
COUNT(DISTINCT s.siparis_id) AS toplam_siparis_sayisi,
COUNT(DISTINCT y.yorum_id) AS toplam_yorum_sayisi
FROM tbl_restoranlar r
LEFT JOIN tbl_siparisler s ON r.restoran_id = s.restoran_id
LEFT JOIN tbl_yorumlar y ON r.restoran_id = y.restoran_id
GROUP BY r.restoran_id, r.restoran_adi, r.puan;

-- Detaylı Aktif Sepet Görünümü
CREATE VIEW v_MusteriSepetDetay AS
SELECT
s.sepet_id,
m.musteri_id,
CONCAT(m.ad, ' ', m.soyad) AS musteri_ad_soyad,
y.yemek_adi,
y.fiyat AS birim_fiyat,
s.adet,
r.restoran_adi
FROM tbl_sepet s
INNER JOIN tbl_musteriler m ON s.musteri_id = m.musteri_id
INNER JOIN tbl_yiyecekler_icecekler y ON s.yiyecekler_icecekler_id = y.yiyecekler_icecekler_id
INNER JOIN tbl_restoranlar r ON y.restoran_id = r.restoran_id;
