-- Rapordan aktarılmış örnekler; mevcut SQL dökümüyle uyumluluk test edilmedi.

-- 1- Aktif ve Hizmete Açık Olan Restoranların Listelenmesi
SELECT restoran_id, restoran_adi, min_sepet_tutari, puan
FROM tbl_restoranlar
WHERE aktif_mi = 1;

-- 2- Fiyatı 150 TL ile 300 TL Arasında Olan Yemeklerin Listelenmesi
SELECT yiyecekler_icecekler_id, yemek_adi, fiyat
FROM tbl_yiyecekler_icecekler
WHERE fiyat BETWEEN 150.00 AND 300.00;

-- 3- Teslim Edilen Siparişlerin Listelenmesi
SELECT siparis_id, musteri_id, toplam_tutar, siparis_tarihi
FROM tbl_siparisler
WHERE siparis_durumu = 'Teslim Edildi';

-- 4- "Yüksek" Öncelikli Aktif Destek Taleplerinin Listelenmesi
SELECT talep_id, musteri_id, konu, durum
FROM tbl_talepler
WHERE oncelik = 'Yüksek' AND durum = 'Açık';

-- 5- Yemeklerin Ait Oldukları Restoran ve Kategori İsimleriyle Listelenmesi
SELECT y.yemek_adi, r.restoran_adi, k.kategori_adi, y.fiyat
FROM tbl_yiyecekler_icecekler y
INNER JOIN tbl_restoranlar r ON y.restoran_id = r.restoran_id
INNER JOIN tbl_kategoriler k ON y.kategori_id = k.kategori_id;

-- 6- Sipariş Veren Müşterilerin ve Sipariş Geçtikleri Restoranların Listelenmesi
SELECT s.siparis_id, m.ad AS musteri_ad, m.soyad AS musteri_soyad, r.restoran_adi, s.toplam_tutar
FROM tbl_siparisler s
INNER JOIN tbl_musteriler m ON s.musteri_id = m.musteri_id
INNER JOIN tbl_restoranlar r ON s.restoran_id = r.restoran_id;

-- 7- Yapılan Yorumların Müşteri ve Restoran İsimleriyle Listelenmesi
SELECT y.yorum_id, m.ad AS musteri_ad, r.restoran_adi, y.yorum_metni, y.lezzet_puani
FROM tbl_yorumlar y
INNER JOIN tbl_musteriler m ON y.musteri_id = m.musteri_id
INNER JOIN tbl_restoranlar r ON y.restoran_id = r.restoran_id;

-- 8-İade Edilen Siparişlerin İade Nedenleri ve Tutarlarıyla Listelenmesi
SELECT i.iade_id, s.siparis_id, i.iade_nedeni, i.iade_tutari, i.iade_durumu
FROM tbl_iadeler i
INNER JOIN tbl_siparisler s ON i.siparis_id = s.siparis_id;

-- 9- Müşterilerin Alışveriş Sepetindeki Ürün Detayları ve Adetleri
SELECT m.ad, m.soyad, y.yemek_adi, s.adet, y.fiyat
FROM tbl_sepet s
INNER JOIN tbl_musteriler m ON s.musteri_id = m.musteri_id
INNER JOIN tbl_yiyecekler_icecekler y ON s.yiyecekler_icecekler_id = y.yiyecekler_icecekler_id;

-- 10- Restoranların Güncel Kampanyalarının Detaylı Listesi
SELECT r.restoran_adi, k.kampanya_adi, k.kampanya_turu, k.min_sepet_tutari, k.indirim_tutari
FROM tbl_kampanyalar k
INNER JOIN tbl_restoranlar r ON k.restoran_id = r.restoran_id
WHERE k.aktif_mi = 1;

-- 11- Restoran Başına Toplam Elde Edilen Ciro
SELECT r.restoran_adi, SUM(s.toplam_tutar) AS toplam_ciro
FROM tbl_siparisler s
INNER JOIN tbl_restoranlar r ON s.restoran_id = r.restoran_id
WHERE s.siparis_durumu = 'Teslim Edildi'
GROUP BY r.restoran_adi;

-- 12- Kategorilere Göre Ortalama Yemek Fiyatları
SELECT k.kategori_adi, ROUND(AVG(y.fiyat), 2) AS ortalama_fiyat
FROM tbl_yiyecekler_icecekler y
INNER JOIN tbl_kategoriler k ON y.kategori_id = k.kategori_id
GROUP BY k.kategori_adi;

-- 13- Sistemde Hiç Sipariş Vermemiş Pasif Müşterilerin Tespiti
SELECT m.musteri_id, m.ad, m.soyad
FROM tbl_musteriler m
LEFT JOIN tbl_siparisler s ON m.musteri_id = s.musteri_id
WHERE s.siparis_id IS NULL;

-- 14- Genel Puanı, Tüm Restoranların Ortalama Puanından Yüksek Olanlar
SELECT restoran_adi, puan
FROM tbl_restoranlar
WHERE puan > (SELECT AVG(puan) FROM tbl_restoranlar);

-- 15- Her Kullanıcının Son Siparişi
SELECT
m.musteri_id,
m.ad AS musteri_ad,
m.soyad AS musteri_soyad,
s.siparis_id,
r.restoran_adi,
s.toplam_tutar,
s.siparis_durumu,
s.siparis_tarihi
FROM tbl_siparisler s
INNER JOIN tbl_musteriler m ON s.musteri_id = m.musteri_id
INNER JOIN tbl_restoranlar r ON s.restoran_id = r.retoran_id
WHERE s.siparis_tarihi = (
SELECT MAX (sub_s.siparis_tarihi)
FROM tbl_siparisler sub_s
WHERE sub_s.musteri_id = s.musteri_id
)
ORDER BY s.siparis_tarihi DESC;

-- 16- En Çok Favorilenen İlk 3 Restoran
SELECT
r.restoran_id,
r.restoran_adi,
r.puan,
COUNT(f.favori_id) AS toplam_favori_sayisi
FROM tbl_favoriler f
INNER JOIN tbl_restoranlar r ON f.restoran_id = r.restoran_id
GROUP BY r.restoran_id, r.restoran_adi, r.puan
ORDER BY toplam_favori_sayisi DESC
LIMIT 3;
