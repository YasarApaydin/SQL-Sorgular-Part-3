SELECT * FROM [dbo].[vw__ogrenci_bilgisi]

ALTER view vw__ogrenci_bilgisi
as 
SELECT ogr_no,adi,soyadi,bol_adi   
from ogrenci,bolumler
where ogrenci.bol_no=bolumler.bol_no



create view vw_transkript
as 
SELECT ogrenci.ogr_no,adi,soyadi,ders_adi,vize,final,vize*0.4+final*0.6 as ort
FROM ogrenci,dersler,notlar
where ogrenci.ogr_no=notlar.ogr_no and notlar.ders_kodu=dersler.ders_kodu and (vize*0.4+final*0.6) >= 50

SELECT * FROM vw_transkript
DROP view vw_transkript

SELECT * FROM INFORMATION_SCHEMA.VIEWS
sp_helptext vw__ogrenci_bilgisi

ALTER view vw__ogrenci_bilgisi
WITH ENCRYPTION
as 
SELECT ogr_no,adi,soyadi,bol_adi   
from ogrenci,bolumler
where ogrenci.bol_no=bolumler.bol_no

create index ogrenci_indexs  on ogrenci(adi)
select * from ogrenci
sp_helpindex ogrenci
select * from CUSTOMERSYEDEK
create index Customeryedek_indexs  on CUSTOMERSYEDEK(NAMESURNAME)
sp_helpindex CUSTOMERSYEDEK