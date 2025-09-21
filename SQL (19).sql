-- Kategori numarasý 5 olan teknoloji ürünlerinin ortalama satýþ fiyatý nedir?
SELECT AVG(satis_fiyat) FROM urunler where kategori_id=5


SELECT STR(AVG(satis_fiyat))+' TL' as 'ORTALAMA FÝYAT' FROM urunler where kategori_id=5

SELECT STR(12.55)
SELECT STR(12.35, 5, 2)

--104 numaralý firmadan temin edilen ürünlerin sayýsý ve toplam alýþ fiyatý nedir
SELECT COUNT(urun_id) as 'URUN SAYISI',SUM(alis_fiyat) as 'TOPLAM ALIÞ' FROM urunler where firma_id=104 
-- Markette alýþ fiyatý 20 TL ve üzerinde, kategori numarasý 4 olan ürünlerin sayýsý nedir?
SELECT COUNT(urun_id) as 'URUN SAYISI' FROM urunler  WHERE alis_fiyat >=20 and kategori_id=4

--Her kategoride kaçar adet ürün olduðunu aþaðýdaki gibi görüntüleyen SQL ifadesini yazalým.
SELECT kategori_id,COUNT(*) from urunler group by kategori_id

-- Ürünler tablosundaki ürünlerin kategorilerine göre toplam satýþ fiyatýný aþaðýdaki gibi görüntüleyen SQL ifadesini yazalým

SELECT kategori_id,SUM(satis_fiyat) from urunler group by kategori_id

--Fakülte veritabanýna göre Notlar tablosundaki her dersin genel not ortalamasýný aþaðýdaki gibi gösteren SQL kodunu yazýn
SELECT ders_kodu,FLOOR(ROUND(AVG(vize*0.4+final*0.6),0))  as 'DERS ORTALAMASI' FROM notlar GROUP BY ders_kodu
SELECT ders_kodu,STR(AVG(vize*0.4+final*0.6)) as 'DERS ORTALAMASI' FROM notlar GROUP BY ders_kodu

-- Ürün kategorisine göre ortalama satýþ fiyatý 20 TL üzerinde olan kategorileri ekrandaki gibi listeleyen SQL ifadesini yazalým
SELECT kategori_id,STR(avg(satis_fiyat)) FROM urunler   group by kategori_id Having avg(satis_fiyat)>20

-- Fakülte veritabanýna göre öðrenci sayýsý 15 den fazla olan derslerin kodunu ve öðrenci sayýlarýný listeleyin
SELECT ders_kodu, count(*)  FROM notlar group by ders_kodu having count(*)>15

SELECT * FROM notlar

--Fakülte veritabanýna göre öðrencilerin numarasýný, adýný, soyadýný ve bölüm adý bilgilerini listeleyiniz.

SELECT o.adi,o.ogr_no,o.soyadi,b.bol_adi FROM ogrenci o,bolumler b where o.bol_no=b.bol_no 

--Doðum yeri Ýstanbul olan öðrencilerin adýný, soyadýný, bölüm adýný ve doðum yerini listeleyiniz
SELECT o.adi,o.soyadi,b.bol_adi,o.dogum_tar FROM  ogrenci as o,bolumler as b where o.bol_no=b.bol_no and o.dogum_yeri='Ýstanbul'

--Öðrencilerin numarasýný, adýný, soyadýný, bölüm adýný ve aldýklarý derslerin adýný ders koduna göre listeleyin.
SELECT o.ogr_no,o.adi,o.soyadi,b.bol_adi,d.ders_adi FROM ogrenci o,bolumler b,notlar n,dersler d where o.bol_no=b.bol_no and o.ogr_no=n.ogr_no and n.ders_kodu=d.ders_kodu order by d.ders_kodu

--Öðrencilerin numarasýný, adýný, soyadýný, aldýklarý derslerin kodunu, adýný ve dersin yýl sonu ortalamasýný, ortalamaya göre azalacak þekilde ekrandaki gibi listeleyen SQL kodunu yazýn.

SELECT o.ogr_no,o.adi,o.soyadi,d.ders_kodu,d.ders_adi,STR(n.vize*0.4+n.final*0.6) as ORT FROM ogrenci o,notlar n,dersler d where o.ogr_no=n.ogr_no and n.ders_kodu=d.ders_kodu order by n.vize*0.4+n.final desc

-- Erkek öðrencilerin öðrenci numarasýný, adýný, soyadýný ve bölüm adýný listeleyiniz.
SELECT o.ogr_no,o.adi,o.soyadi,b.bol_adi FROM ogrenci o INNER JOIN bolumler b on o.bol_no=b.bol_no where o.cinsiyet=0

--Mesleki Ýngilizce dersini alan öðrencilerin ad, soyad ve bölüm bilgilerini listeleyen SQL kodunu yazýnýz.
SELECT o.adi,o.soyadi,d.ders_adi,b.bol_adi FROM ogrenci o 
INNER JOIN bolumler b on o.bol_no=b.bol_no 
INNER JOIN notlar n on o.ogr_no=n.ogr_no 
INNER JOIN dersler d on n.ders_kodu=d.ders_kodu
where d.ders_kodu=104
SELECT * FROM dersler


SELECT ogrenci.ogr_no, adi, soyadi, vize, final FROM ogrenci
LEFT JOIN notlar ON ogrenci.ogr_no = notlar.ogr_no
ORDER BY ogrenci.ogr_no



--Yazýlým Mühendisliðinde okuyan öðrencilerin numarasýný, adýný ve soyadýný listeleyiniz
SELECT ogr_no,adi,soyadi from ogrenci where bol_no=(SELECT bol_no FROM bolumler where bol_no=1)
select * from ogrenci

--Vize sýnavý 40 ve üzeri olan öðrencilerin ad ve soyad bilgilerini listeleyin
SELECT adi,soyadi FROM ogrenci where ogrenci.ogr_no IN (SELECT ogr_no from notlar where 40 >= vize) order by ogrenci.ogr_no


-- Matematik 2 dersinden Vize sýnavý 40 ve üzeri olan öðrencilerin ad ve soyad bilgilerini ada göre artan olacak þekilde ekrandaki gibi listeleyin
SELECT adi,soyadi from ogrenci where ogr_no IN (SELECT ogr_no from notlar where ders_kodu =(SELECT ders_kodu  from dersler where ders_adi='Matematik 2') and vize >=40 ) order by adi
SELECT * FROM dersler

--108 kodlu dersin vize notu, vize ortalamasýndan büyük olan öðrencilerin ad, soyad ve vize notunu listeleyen SQL kodunu yazýnýz.
SELECT adi, soyadi, vize, ders_kodu 
FROM ogrenci, notlar 
WHERE ogrenci.ogr_no=notlar.ogr_no AND vize>(SELECT AVG(vize) FROM notlar 
WHERE notlar.ders_kodu=108) AND notlar.ders_kodu=108

SELECT * FROM notlar where ders_kodu=108


CREATE VIEW vw_ogrenci_bolumler
AS
SELECT ogr_no,adi,soyadi,bol_adi,bolumler.bol_no,dogum_yeri
FROM ogrenci, bolumler
WHERE ogrenci.bol_no=bolumler.bol_no

select * from vw_ogrenci_bolumler

--FAKULTE veritabaný kullanýlarak aþaðýdaki çýktýyý veren vw_transkript adýndaki View nesnesini oluþturun ve görüntüleyin (ortalama için vizenin %40’ý, finalin %60’ý)

create view  vw_transkript
as
SELECT o.ogr_no,o.adi,o.soyadi,d.ders_adi,vize,final,ROUND(0.4*vize +0.6*final,1)as ORT from ogrenci o,dersler d,notlar n where o.ogr_no=n.ogr_no and n.ders_kodu=d.ders_kodu  

--Vizesi 70 ve 90 arasýndaki öðrencilerin sadece adýný, soyadýný, dersin adýný ve vize sýnavýný listeleyiniz

SELECT adi,soyadi,d.ders_adi,vize FROM ogrenci o,notlar n,dersler d where o.ogr_no=n.ogr_no and vize >=70 and vize <= 90 and  d.ders_kodu=n.ders_kodu

alter view  vw_ogrenci_bolumler
as
SELECT ogr_no,adi,soyadi,bol_adi
FROM ogrenci, bolumler
WHERE ogrenci.bol_no=bolumler.bol_no

--Oluþturulan vw_transkript adýndaki View nesnesini sadece baþarýlý öðrencileri gösterecek þekilde deðiþtiriniz. ortalamasý 50 ve üzeri olan öðrenciler baþarýlý sayýlmaktadýr


SELECT * FROM INFORMATION_SCHEMA.VIEWS
sp_helptext vw_ogrenci_bolumler

DECLARE @vize INT,@final  int,@bn float
SET @vize = 60
SET @final = 100
SET @bn= @vize * 0.4 + @final * 0.6

DECLARE @ad VARCHAR(30), @soyad VARCHAR(30)
SELECT @ad = adi, @soyad = soyadi FROM ogrenci 
WHERE ogr_no = 1195613033

DECLARE @enyuksekfinal1 int
SELECT @enyuksekfinal1 = MAX(final) FROM notlar
WHERE ders_kodu = 104
SELECT adi, soyadi, final FROM ogrenci, notlar
WHERE ogrenci.ogr_no = notlar.ogr_no AND
ders_kodu = 104 AND final = @enyuksekfinal1

select MAX(final) from notlar


SELECT * FROM ogrenci where adi like 'HAKAN%' and soyadi like 'ÖZTÜRK%'

print 'Merhaba'