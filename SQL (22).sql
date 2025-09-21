Declare @ad Varchar(20)='Yaþar'
DECLARE @vize int 
SET @vize=100
Select @vize

DECLARE @vize1 INT,@final int , @ort float
Set @vize1=60
set @final=100
Set @ort=@vize1*0.4+@final*0.6
Select @ort

 Declare @ad1 VARCHAR(30),@soyad VARCHAR(30)
 Select @ad1=adi,@soyad=soyadi from ogrenci
 where ogr_no=1094513146

 select * from ogrenci
  SELECT  adi,soyadi,ders_kodu,final from ogrenci,notlar where ogrenci.ogr_no=notlar.ogr_no and ders_kodu =104 order by final asc


  DECLARE @enyuksekfinal int
  select @enyuksekfinal=MAX(final) from notlar where ders_kodu=104

 Select adi,soyadi,ders_kodu,final from ogrenci, notlar where ogrenci.ogr_no=notlar.ogr_no and ders_kodu=104 and final=@enyuksekfinal


 DECLARE @endusukfinal int
 SELECT @endusukfinal=MIN(final) from notlar where ders_kodu=104
 SELECT adi,soyadi,ders_kodu,final from ogrenci,notlar
where ogrenci.ogr_no=notlar.ogr_no and ders_kodu=104 and final=@endusukfinal


Declare @gunler TABLE(
gun_no INT,
gun_kÝsa varchar(3),
gun varchar(20)
)

INSERT INTO @gunler values 
(1,'Pzt','Pazartesi'),
(2,'Sal','Salý'),
(3,'Crþ','Carþamba'),
(4,'Prþ','Perþembe'),
(5,'Cum','Cuma'),
(6,'Cmt','Cumartesi'),
(7,'Pzr','Pazar')


SELeCT * from @gunler


PRINT 'Merhaba Dünya'
Declare @ad3 VARCHAR(10)='Yaþar',@soyad1 varchar(10)='Apaydýn'
print @ad3
print @ad3+' '+@soyad1
print 5+12
print DATEPART(YYYY,Getdate())

select   @@CONNECTIONS AS 'OTURUM AÇMA' 
SELECT @@MAX_CONNECTIONS AS 'MAX BAÐLANTI'

SELECT @@SERVERNAME
SELECT @@VERSION

SELECT * FROM ogrenci
PRINT @@ROWCOUNT

select @@LANGID,@@LANGUAGE


IF MONTH(GETDATE())=3
PRINT 'Aylardan MART'

IF MONTH(GETDATE()) IN (1,2,3,4,5,6,7,8,9,10,11,12)
PRINT 'TEK AYLAR'
ELSE 
PRINT 'CÝFT AYLAR'


IF YEAR(GETDATE()) %2=0
PRINT 'CÝFT YIL'
ELSE 
PRINT 'TEK YIL'

IF YEAR(GETDATE()) <> YEAR(DATEADD(DAY,1,GETDATE()))
PRINT 'Bugün Yýlýn son günü'
else 
IF MONTH(GETDATE()) <> MONTH(DATEADD(DAY,1,GETDATE()))
PRINT 'Bugün Ayýn Son Günü Ama Yýlýn Son Günü Deðil'
else 
print 'Bugun ayýn son günü deðil'


IF NOT EXISTS (SELECT * FROM ogrenci)
BEGIN
drop table ogrenci
print 'Tablonuz veri tabanýndan silindi'
end


DECLARE @say int
 select    @say=Count(*) from ogrenci
 if  @say=0
 begin
 drop table ogrenci
print 'Tablonuz veri tabanýndan silindi'
end


select * from ogrenci
if @@ROWCOUNT=0
begin
 drop table ogrenci
print 'Tablonuz veri tabanýndan silindi'
end

select * from ogrenci

SELECT adi,soyadi,
case cinsiyet
when 0 then 'Erkek'
when 1 then 'Kadýn'
end as 'cinsiyet'
from ogrenci


select adi,soyadi,
case 
when cinsiyet=0 then 'Erkek'
when cinsiyet=1 then 'Kadýn'
end as 'Cinsiyet'
from ogrenci


Select ogr_no,vize,final,vize*0.4+final*0.6 as bn ,
case 
when vize*0.4+final*0.6 >= 50 then 'BAÞARILI'
when vize*0.4+final*0.6 <= 50 then 'BAÞARISIZ'
END as 'Durum'
from notlar


SELECT adi,soyadi,
IIF(cinsiyet=0,'Erkek','Kadýn') as cinsiyet from ogrenci




SELECT ogrenci.ogr_no,adi,soyadi,ders_adi,vize,final,vize*0.4+0.6*final as ort,
case
WHEN         vize*0.4+0.6*final >=90 then 'AA'
WHEN          vize*0.4+0.6*final >=85 and vize*0.4+0.6*final <=89  then 'BA'
WHEN          vize*0.4+0.6*final >=80 and vize*0.4+0.6*final <=84 then 'BB'
WHEN          vize*0.4+0.6*final >=75 and vize*0.4+0.6*final <=79 then 'CB'
WHEN          vize*0.4+0.6*final >=65 and vize*0.4+0.6*final <=74 then 'CC'
WHEN          vize*0.4+0.6*final >=55 and vize*0.4+0.6*final <=64 then 'DC'
WHEN          vize*0.4+0.6*final >=50 and vize*0.4+0.6*final <=54 then 'DD'
WHEN          vize*0.4+0.6*final >=30 and vize*0.4+0.6*final <=49 then 'FD'
WHEN          vize*0.4+0.6*final >=0 and vize*0.4+0.6*final <=29 then 'DD'
end as 'Harf notu',

case
WHEN         vize*0.4+0.6*final >=90 then 'Pekiyi'
WHEN          vize*0.4+0.6*final >=85 and vize*0.4+0.6*final <=89  then 'Ýyi-Pekiyi'
WHEN          vize*0.4+0.6*final >=80 and vize*0.4+0.6*final <=84 then 'Ýyi'
WHEN          vize*0.4+0.6*final >=75 and vize*0.4+0.6*final <=79 then 'Orta-Ýyi'
WHEN          vize*0.4+0.6*final >=65 and vize*0.4+0.6*final <=74 then 'Orta'
WHEN          vize*0.4+0.6*final >=55 and vize*0.4+0.6*final <=64 then 'Orta-Geçer'
WHEN          vize*0.4+0.6*final >=50 and vize*0.4+0.6*final <=54 then 'Koþullu Geçer'
WHEN          vize*0.4+0.6*final >=30 and vize*0.4+0.6*final <=49 then 'Baþarýsýz'
WHEN          vize*0.4+0.6*final >=0 and vize*0.4+0.6*final <=29 then 'Baþarýsýz'
end as 'Durum'
FROM ogrenci,dersler,notlar 
where ogrenci.ogr_no=notlar.ogr_no and dersler.ders_kodu=notlar.ders_kodu


select * from ogrenci
