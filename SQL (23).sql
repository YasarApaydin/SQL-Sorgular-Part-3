Select SUM(satis_fiyat) as TOPLAM FROM urunler
use FAKULTE
SELECT * FROM notlar
SELECT AVG(final) FROM notlar  GROUP BY ders_kodu
--Kategori numarasý 5 olan teknoloji ürünlerinin ortalama satýþ fiyatý nedir
USE market
SELECT avg(satis_fiyat) FROM urunler where kategori_id = 5
-- Örnek2 deki sorgu için aþaðýdaki sonucu döndüren SQL komutu nedir?
select STR(AVG(satis_fiyat)) from urunler  where kategori_id = 5
select STR(MAX(satis_fiyat)) as MAXI from urunler
SELECT COUNT(ogr_no) FROM ogrenci
--104 numaralý firmadan temin edilen ürünlerin sayýsý ve toplam alýþ fiyatý nedir?
SELECT COUNT(urun_id),SUM(alis_fiyat)  FROM urunler WHERE firma_id = 104
-- Markette alýþ fiyatý 20 TL ve üzerinde, kategori numarasý 4 olan ürünlerin sayýsý nedir?
SELECT COUNT(*) FROM urunler where alis_fiyat >=20 and kategori_id = 4
SELECT kategori_id,COUNT(*) FROM urunler group by kategori_id
--Ürünler tablosundaki ürünlerin kategorilerine göre toplam satýþ fiyatýný aþaðýdaki gibi görüntüleyen SQL ifadesini yazalým.
SELECT kategori_id,sum(satis_fiyat) FROM urunler group by kategori_id
use FAKULTE
SELECT ders_kodu,FLOOR(ROUND(AVG(vize*0.4+final*0.6),0)) as 'DERS ORTALAMASI' FROM notlar group by ders_kodu
-- Ürün kategorisine göre ortalama satýþ fiyatý 20 TL üzerinde olan kategorileri ekrandaki gibi listeleyen SQL ifadesini yazalým
SELECT kategori_id,AVG(satis_fiyat) from urunler group by kategori_id HAVING AVG(satis_fiyat) >20
--Fakülte veritabanýna göre öðrenci sayýsý 15 den fazla olan derslerin kodunu ve öðrenci sayýlarýný listeleyin.
select ders_kodu,COUNT(*) from notlar GROUP BY ders_kodu HAVING COUNT(*)>15
SELECT * FROM ogrenci
SELECT ogr_no,adi,soyadi,bol_adi FROM ogrenci,bolumler where ogrenci.bol_no = bolumler.bol_no
SELECT adi,soyadi,bol_adi,dogum_yeri FROM ogrenci as o,bolumler as b where o.bol_no = b.bol_no and dogum_yeri = 'Ýstanbul'
SELECT adi,soyadi,bol_adi,dogum_yeri,ders_adi,o.ogr_no FROM ogrenci as o,bolumler as b, notlar as n, dersler as d where o.bol_no = b.bol_no and o.ogr_no=n.ogr_no and n.ders_kodu = d.ders_kodu
-- Öðrencilerin numarasýný, adýný, soyadýný, bölüm adýný ve aldýklarý derslerin adýný ders koduna göre artan listeleyin.
SELECT o.ogr_no,adi,soyadi,bol_adi,ders_adi  from ogrenci as o, bolumler as b , notlar as n, dersler as d where o.bol_no = b.bol_no and o.ogr_no= n.ogr_no and n.ders_kodu=d.ders_kodu ORDER BY d.ders_kodu
--Öðrencilerin numarasýný, adýný, soyadýný, aldýklarý derslerin kodunu, adýný ve dersin yýl sonu ortalamasýný, ortalamaya göre azalacak þekilde ekrandaki gibi listeleyen SQL kodunu yazýn
SELECT adi,soyadi,O.ogr_no,D.ders_kodu,D.ders_adi,STR(vize*0.4+final*0.6) as 'DERSÝN ORTALAMASI' FROM ogrenci O, bolumler B , notlar N, dersler D WHERE O.bol_no = B.bol_no and O.ogr_no = N.ogr_no and N.ders_kodu = D.ders_kodu ORDER BY 'DERSÝN ORTALAMASI' DESC
SELECT adi,soyadi,O.ogr_no,D.ders_kodu,D.ders_adi,FLOOR(ROUND(vize*0.4+final*0.6,0)) as 'DERSÝN ORTALAMASI' FROM ogrenci O, bolumler B , notlar N, dersler D WHERE O.bol_no = B.bol_no and O.ogr_no = N.ogr_no and N.ders_kodu = D.ders_kodu ORDER BY 'DERSÝN ORTALAMASI' DESC
--Erkek öðrencilerin öðrenci numarasýný, adýný, soyadýný ve bölüm adýný listeleyiniz.
select o.adi,o.soyadi,o.ogr_no,b.bol_adi from ogrenci o Inner join bolumler b on o.bol_no=b.bol_no where  cinsiyet = 0
--Mesleki Ýngilizce dersini alan öðrencilerin ad, soyad ve bölüm bilgilerini listeleyen SQL kodunu yazýnýz. 
--Mesleki Ýngilizce dersini alan öðrencilerin ad, soyad ve bölüm bilgilerini listeleyen SQL kodunu yazýnýz.

SELECT * FROM dersler
SELECT o.adi,o.soyadi,d.ders_adi,b.bol_adi  from bolumler  b
Inner join ogrenci o on b.bol_no= o.bol_no 
Inner join  notlar n on o.ogr_no = n.ogr_no
INNER JOIN  dersler d on n.ders_kodu = d.ders_kodu
where d.ders_adi like 'Ýngilizce III'

SELECT ogrenci.ogr_no, adi, soyadi, vize, final FROM ogrenci
RIGHT JOIN notlar ON ogrenci.ogr_no = notlar.ogr_no
ORDER BY ogrenci.ogr_no

SELECT ogrenci.ogr_no, adi, soyadi, vize, final FROM ogrenci
LEFT JOIN notlar ON ogrenci.ogr_no = notlar.ogr_no
ORDER BY ogrenci.ogr_no



USE FAKULTE
GO
create view vw__ogrenci_bilgisi
As 
SELECT ogr_no, adi, soyadi, bol_adi, ogrenci.bol_no,dogum_yeri
FROM ogrenci, bolumler
WHERE ogrenci.bol_no = bolumler.bol_no

SELECT * from vw__ogrenci_bilgisi
--FAKULTE veritabaný kullanýlarak aþaðýdaki çýktýyý veren vw_transkript adýndaki View nesnesini oluþturun ve görüntüleyin (ortalama için vizenin %40’ý, finalin %60’ý)
create view  vw_transkript
AS 
SELECT ogrenci.ogr_no,adi,soyadi,ders_adi,vize,final,(vize*0.4 + final * 0.6)as ort from dersler,ogrenci,notlar where  ogrenci.ogr_no=notlar.ogr_no and notlar.ders_kodu=dersler.ders_kodu 

SELECT * FROM vw_transkript where adi like 'E%'

SELECT adi,soyadi,ders_adi,vize FROM vw_transkript where vize BETWEEN  70 and 90 order by vize desc
