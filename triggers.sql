-- Rapordan aktarılmış örnekler; mevcut SQL dökümüyle uyumluluk test edilmedi.
-- Eski şifreyi kaydeden örnek güvenlik nedeniyle devre dışı bırakılmıştır.
-- 
-- 1: Müşteri Şifresini Değiştirdiğinde Eski Şifreyi Loglayan Trigger
-- DELIMITER //
-- CREATE TRIGGER tg_MusteriSifreLog
-- AFTER UPDATE ON tbl_musteriler
-- FOR EACH ROW
-- BEGIN
-- IF OLD.sifre <> NEW.sifre THEN
-- INSERT INTO tbl_sifre_log (musteri_id, eski_sifre, degisim_tarihi)
-- VALUES (OLD.musteri_id, OLD.sifre, NOW());
-- END IF;
-- END //
-- DELIMITER ;

-- 2: Sipariş Durumu 'Teslim Edildi' Olduğunda Otomatik Bildirim Üreten trigger
DELIMITER //
CREATE TRIGGER tg_SiparisTeslimBildirimi
AFTER UPDATE ON tbl_siparisler
FOR EACH ROW
BEGIN
IF OLD.siparis_durumu <> 'Teslim Edildi' AND NEW.siparis_durumu = 'Teslim Edildi' THEN
INSERT INTO tbl_bildirimler (musteri_id, baslik, mesaj, okundu_mu, gonderim_tarihi)
VALUES (
NEW.musteri_id,
'Siparişiniz Teslim Edildi!',
'Afiyet olsun! Siparişiniz kuryemiz tarafından başarıyla teslim edilmiştir. Hizmetimizi yorumlayarak bizi değerlendirebilirsiniz.',
0,
NOW()
);
END IF;
END //
DELIMITER ;
