-- Ödünç tablosunda veri tipi para olacak þekilde “Gecikme Cezasý” adýnda yeni bir alan ekleyen SQL kodunu yazýnýz
Alter table odunc
add GecikmeCeza money NOT null default(space(0))

--Üye tablosundaki adres alanýný boþ geçilemez ve karakter uzunluðu 80 olacak þekilde deðiþtiren SQL kodunu yazýnýz. 
ALTER table uye ALTER COLUMN adres VARCHAR(80) not null

--Aktif üye olarak, kendi bilgilerinizi ve 3 (Ömer, Bade, Feyza) öðrenciye ait bilgileri üye tablosuna ekleyen SQL kodunu yazýnýz. 
SELECT * FROM uye
INSERT INTO uye(uye_no,uye_ad,uye_soyadi,adres,aktifmi) VALUES(1,'Yaþar','Apaydýn','Hatay/Payas Karacami mah.' ,'Evet')
INSERT INTO uye(uye_no,uye_ad,uye_soyadi,adres,aktifmi) VALUES(2,'Ömer','asdasldasl','Hatay/Payas Karacami mah.' ,'Evet')
INSERT INTO uye(uye_no,uye_ad,uye_soyadi,adres,aktifmi) VALUES(3,'Bade','dffdyhnhgggg','Hatay/Payas Karacami mah.' ,'Evet')
INSERT INTO uye(uye_no,uye_ad,uye_soyadi,adres,aktifmi) VALUES(4,'Feyza','efdfdf','Hatay/Payas Karacami mah.' ,'Evet')


--Ahmet Hamdi Tanpýnar’ýn Saatleri Ayarlama Enstitüsü adlý kitap bilgilerini kitap, kitap_yazar ve yazar tablolarýna ekleyen SQL  kodunu yazýnýz. 
SELeCT * FROM yazar
INSERT INTO kitap(kitap_no,kitap_adi,isbn_no,sayfa_sayisi,kitap_ozeti) VALUES(1,'Saatleri Ayarlama Enstitüsü ',9789,382,'Türk insanýnýn Doðu ile Batý arasýnda bocalamasýný irdeler')
INSERT INTO kitap_yazar(kitap_yazar_no,kitap_no,yazar_no) values(1,1,1)
INSERT INTO yazar(yazar_no,adi,soyadi,dogum_tar,biyografi) values(1,'Ahmet Hamdi','Tanpýnar','11991101','sadjasdjaskdjasd')

--Dostoyevksi Suç ve ceza, Beyaz Geceler ve Kumarbaz isimli kitaplarýný ve onlara baðlý tablo bilgilerini veri tabanýna ekleyen SQL kodunu yazýnýz. 
SELeCT * FROM kitap
INSERT INTO kitap(kitap_no,kitap_adi,isbn_no,sayfa_sayisi,kitap_ozeti) VALUES(2,'Suç ve ceza',4833,352,' Dostoyevski tarafýndan yazýlan psikolojik ve dram türündeki romandýr')
INSERT INTO kitap(kitap_no,kitap_adi,isbn_no,sayfa_sayisi,kitap_ozeti) VALUES(3,'Beyaz Geceler',1233,452,' Dostoyevski tarafýndan yazýlan psikolojik ve dram türündeki romandýr')
INSERT INTO kitap(kitap_no,kitap_adi,isbn_no,sayfa_sayisi,kitap_ozeti) VALUES(4,'Kumarbaz',1265,500,' Dostoyevski tarafýndan yazýlan psikolojik ve dram türündeki romandýr')
INSERT INTO kitap_yazar(kitap_yazar_no,kitap_no,yazar_no) values(2,2,2)
INSERT INTO kitap_yazar(kitap_yazar_no,kitap_no,yazar_no) values(3,3,2)
INSERT INTO kitap_yazar(kitap_yazar_no,kitap_no,yazar_no) values(4,4,2)
INSERT INTO yazar(yazar_no,adi,soyadi,dogum_tar,biyografi) values(2,'Fyodor','Dostoyevski','1866','sadjasdjaskdjasd')

-- Dostoyevski’nin adýný Fyodor Dostoyevski olarak güncelleyen SQL kodunu yazýnýz
UPDATE yazar SET adi='Fyodor Dostoyevski' WHERE adi='Fyodor'


--Ömer adlý üyenin 2021 Þubat, Bade’nin 2021 Mart ve Feyza’nýn 2021 Temmuz ayýnda ödünç aldýðý kitabýn ödünç kayýt bilgilerini ekleyen SQL kodunu yazýnýz. 
SELECT * FROM uye
SELECT * FROM odunc
INSERT INTO odunc(odunc_no,uye_no,verme_tarihi,verme_sure,geldinmi,GecikmeCeza) VALUES(1,2,'20211102',4,'Yok',12)
INSERT INTO odunc(odunc_no,uye_no,verme_tarihi,verme_sure,geldinmi,GecikmeCeza) VALUES(2,3,'20211103',4,'Yok',20.45)
INSERT INTO odunc(odunc_no,uye_no,verme_tarihi,verme_sure,geldinmi,GecikmeCeza) VALUES(3,4,'20211109',4,'Yok',18.90)


--Beyaz Geceler adlý kitabý veritabanýndan siliniz. 
SELECT * FROM kitap_yazar
SELECT * FROM kitap
DELETE FROM kitap_yazar where kitap_no=3
DELETE FROM kitap where kitap_no=3
