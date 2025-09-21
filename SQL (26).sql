USE FAKULTE
SELECT * FROM notlar
SELECT * FROM ogrenci
SELECT * FROM bolumler
SELECT * FROM dersler
INSERT INTO ogrenci VALUES (1094513146,'Yaþar','Apaydýn','HATAY','19991105',0,'','',1)
INSERT INTO bolumler VALUES(6,'Cocuk Geliþim ')
INSERT INTO bolumler VALUES(7,'Bilgisayar Mühendisliði')
INSERT INTO ogrenci VALUES(10956139093,' Erdal','Torhan','Kurucaþile','19940205',0,'lüleburgaz','2884174996',1)
SELECT * FROM ogrenci WHERE adi LIKE 'Erdal%'

UPDATE dersler SET akts=3
UPDATE dersler SET teori=2,uygulama=2

UPDATE dersler SET ders_adi='Ýngilizce III' ,kredisi=0 where ders_kodu=104
UPDATE notlar SET final=60    where ogr_no=1175613802  and ders_kodu=102
UPDATE notlar SET final=final+5    where ders_kodu=102
SELECT * FROM notlar  WHERE ogr_no=1175613802 
UPDATE notlar SET vize=(vize/10)+vize    
SELECT * FROM notlar WHERE ogr_no=1095613046 
DELETE FROM notlar WHERE ogr_no=1095613046 


















