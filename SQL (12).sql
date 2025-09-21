USE FAKULTE



SELECT * FROM ogrenci
SELECT adi,soyadi,dogum_tar FROM ogrenci where dogum_tar BETWEEN '01.01.2001' and '12.31.2001'
-- 1999 ve 2001 yýllarý arasýnda doðan kýz öðrencilerin adýný, soyadýný ve doðum tarihi bilgilerini doðum tarihine göre artan olacak þekilde ekranda listeleyin
SELECT adi,soyadi,dogum_tar  from ogrenci where dogum_tar between '01.01.1999' AND '12.31.2001' AND cinsiyet=1 ORDER BY dogum_tar ASC
SELECT TOP 10  PERCENT * FROM ogrenci
SELECT * FROM hocalar where dogum_tarihi is not null
-- Matematik dersinden 70 -95 arasýnda final notu alan öðrencilerin numarasýný ve final notunu ekranda listeleyin.
SELECT  ogr_no,final  from notlar where final between 70 and 95
-- Vize ve final ortalamasý (vize*0.4+final*0.6) 75 üzerindeki öðrencilerin numarasýný ve  ortalamasýný ekrandaki gibi listeleyin
SELECT ogr_no, (vize*0.4+final*0.6)   'ORTALAMA'   FROM notlar WHERE  (vize*0.4+final*0.6) >= 75
-- 2.Öðretim (numarasý 2 ile baþlayan) ve Uzaktan Öðretim (numarasý 3 ile baþlayan) kýz  öðrencilerin ad, soyad (tek alanda olacak) ve yaþ bilgilerini ekrandaki gibi listeleyin
SELECT adi+' '+soyadi as 'Adý Soyadý',YEAR(GETDATE())-YEAR(dogum_tar) AS YAS   FROM ogrenci WHERE (ogr_no like '2%'  or ogr_no like '3%') and cinsiyet =1
SELECT adi,SUBSTRING(adi,1,4) FROM ogrenci
SELECT adi,RIGHT(adi,3) FROM ogrenci
SELECT Lower(adi),soyadi FROM ogrenci
SELECT * FROM hocalar
INSERT INTO  hocalar VALUES(110,UPPER('Selçuk'),Lower('YAZAR'),'Dr.Öðr Üyesi',-5,'19900101')
SELECT LEN(adi),adi FROM ogrenci
SELECT CHARINDEX('Yaþ',adi),adi FROM ogrenci where CHARINDEX('Yaþ',adi)=1
SELECT STR(ogr_no)+'  '+adi+'  '+soyadi as Ogr_Bilgi FROM ogrenci


SELECT DAY(GETDATE())
SELECT *,DATEPART(YYYY,dogum_tar) FROM ogrenci
SELECT *,DATEPART(MM,dogum_tar) FROM ogrenci
SELECT  DATEDIFF(YYYY,dogum_tar,GETDATE()),ADÝ,soyadi,dogum_tar FROM ogrenci

SELECT DATEPART(YYYY,DATEADD(YY,3,GETDATE()))
SELECT ABS(-20)
SELeCT * FROM notlar
SELECT ogr_no,final,vize,Abs(vize-final)  from notlar 
SELECT FLOOR(2.9)
SELECT CEILING(3.1)
SELECT ROUND(12.305,3)
SELECT ogr_no,vize,final,ROUND(Vize*0.4+final*0.6,0) as ORTALAMA FROM notlar
SELECT ogr_no,vize,final,FLOOR(ROUND(vize*0.4+final*0.6,0))  FROM notlar 
SELECT POWER(3,2)
SELECT SQRT(25)
SELECT CEILING(ROUND(RAND()*10,0))
SELECT 8%3
SELECT CONVERT(int,23.565)
SELECT adi+' '+soyadi as Ögrenci,CONVERT(varchar,dogum_tar,103)  FROM ogrenci
SELECT CAST(dogum_tar as varchar(50)) FROM ogrenci
SELECT adi,soyadi,DATEPART(Y,dogum_tar) AS GÜN FROM ogrenci ORDER BY GÜN
SELECT adi,soyadi,DATEPART(W,dogum_tar) AS 'HAFTADAKÝ GÜN' FROM ogrenci 
SELECT adi,soyadi,dogum_tar   from ogrenci where DATEPART(M,dogum_tar)= DATEPART(M,GETDATE()) AND DATEPART(D,dogum_tar)= DATEPART(D,GETDATE())
SELECT adi,soyadi,dogum_tar   from ogrenci where DATEPART(M,dogum_tar)= DATEPART(M,GETDATE())
SELECT adi,soyadi,dogum_tar, DATEDIFF(D,dogum_tar,GETDATE()) AS GÜN  FROM ogrenci  
SELECT CONVERT(VARCHAR,dogum_tar,103)+'  '+adi+'  '+soyadi+' '+CONVERT(varchar,DATEDIFF(YY,dogum_tar,GETDATE())) as 'AD SOYAD' from ogrenci