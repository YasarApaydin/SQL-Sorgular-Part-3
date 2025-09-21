SELECT * FROM Urunler where UrunAdi = (SELECT * FROM Kategoriler where KategoriID=1)
select * from Urunler




-- Yazýlým Mühendisliðinde okuyan öðrencilerin numarasýný, adýný ve soyadýný listeleyiniz.
SELECT ogr_no,adi,soyadi FROM ogrenci WHERE ogrenci.bol_no =(SELECT bol_no FROM bolumler where bol_adi='Yazýlým Mühendisliði')
SELECT * FROM bolumler


SELECT ogr_no, adi, soyadi FROM ogrenci WHERE bol_no = (SELECT bol_no FROM bolumler WHERE bol_adi='Yazýlým Mühendisliði')

 --Vize sýnavý 40 ve üzeri olan öðrencilerin ad ve soyad bilgilerini listeleyin
 SELECT adi,soyadi FROM ogrenci where ogr_no IN (SELECT ogr_no From notlar where vize >= 40) ORDER BY ogrenci.bol_no
 SELECT * FROM ogrenci

--Matematik 2 dersinden Vize sýnavý 40 ve üzeri olan öðrencilerin ad ve soyad bilgilerini ada göre artan olacak þekilde ekrandaki gibi listeleyin


SELECT adi,soyadi from ogrenci where ogr_no IN(SELECT ogr_no FROM notlar where vize>=40 and ders_kodu = (SELECT ders_kodu from dersler where ders_adi = 'Matematik 2')) ORDER BY ogrenci.adi

select * from dersler
-- 108 kodlu dersin vize notu, vize ortalamasýndan büyük olan öðrencilerin ad, soyad ve vize notunu listeleyen SQL kodunu yazýnýz.

SELECT adi,soyadi,vize,ders_kodu from ogrenci,notlar where ogrenci.ogr_no = notlar.ogr_no and  vize >(SELECT AVG(vize)  from notlar where notlar.ders_kodu=108) and notlar.ders_kodu=108  
select * from notlar
select * from ogrenci
SELECT adi,soyadi,vize,ders_kodu FROM ogrenci  inner join  notlar on ogrenci.ogr_no = notlar.ogr_no where vize > (SELECT AVG(vize) from notlar where notlar.ders_kodu=108 ) and notlar.ders_kodu=108