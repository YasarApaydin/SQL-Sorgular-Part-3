use FAKULTE
SELECT * FROM ogrenci
SELECT * FROM hocalar
SELECT adi,SUBSTRING(adi,1,2) FROM ogrenci
SELECT adi,LEFT(adi,3) as ILKUCHARF,soyadi,RIGHT(soyadi,3) as SONUCHARF FROM ogrenci
SELECT LOWER(adi +' '+soyadi) From ogrenci
SELECT UPPER(adi+' '+soyadi) FROM ogrenci
INSERT INTO hocalar VALUES (109,UPPER('Yaþar'),UPPER('Apaydýn'),'HocalarýnMüdürü',0,'19991105');
UPDATE hocalar SET  soyad=UPPER(soyad) 
SELECT adi,LEN(ADÝ) AS ADUZUNLUK FROM ogrenci
SELECT adi,  CHARINDEX('A',adi) as ARANAN FROM ogrenci
SELECT STR(ogr_no)+' '+adi+' '+soyadi AS BITISIK FROM  ogrenci
SELECT GETDATE()
SELECT GETDATE(),YEAR(GETDATE()) AS YIL,MONTH(GETDATE()) AS AY,DAY(GETDATE()) AS GUN
SELECT adi, DATEPART(YYYY,dogum_tar)  FROM ogrenci
SELECT adi, DATEPART(MM,dogum_tar)  FROM ogrenci
SELECT adi,DATEPART(Y,dogum_tar) FROM ogrenci
SELECT * FROM ogrenci
SELECT adi,DATEPART(DD,dogum_tar) FROM ogrenci
SELECT adi, DATEDIFF(YEAR,dogum_tar,GETDATE())as YAS FROM ogrenci
SELECT  DATEDIFF(MM,dogum_tar,GETDATE())/12 FROM ogrenci
SELECT DATEDIFF(DD,dogum_tar,GETDATE()) FROM ogrenci
SELECT * FROM ogrenci
SELECT DATEADD(MM,3,GETDATE())
SELECT GETDATE()
SELECT * FROM notlar
SELECT vize,final,ABS(vize-final)   from notlar
SELECT vize,final,vize*0.2+final*0.8 as ortalama  from notlar
SELECT FLOOR(2.1)
SELECT CEILING(2.1) 
SELECT ROUND(12.4,0)
select vize,final, FLOOR(ROUND(vize*0.4+final*0.6,0)) AS ORTALAMA  FROM notlar
SELECT POWER(2,3)
SELECT SQRT(120)
SELECT FLOOR(RAND()*10)
SELECT CONVERT(INT,23.789)
SELECT CONVERT(varchar,dogum_tar,103)   FROM ogrenci


SELECT adi,soyadi,DATEPART(Y,dogum_tar) AS GUN from ogrenci
SELECT adi,soyadi,DATEPART(W,dogum_tar) FROM ogrenci
SELECT adi,soyadi,DATEDIFF(DAY,dogum_tar,GETDATE()) from ogrenci

SELECT GETDATE()
