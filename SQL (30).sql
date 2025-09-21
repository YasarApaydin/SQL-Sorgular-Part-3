use CRM2;
SELECT * FROM CUSTOMERS;
--Select * from CUSTOMERS;
--SELECT USERNAME_,PASSWORD_,EMAIL FROM USERS;
--SELECT * FROM USERS WHERE USERNAME_ LIKE '%Ya%';
--select USERNAME_ from USERS;

--SELECT * FROM USERS WHERE USERNAME_ IN('N_OZSIMITCI','E_SELIM','E_IBUKVRTVNCV');
--Select * from USERS WHERE USERNAME_ LIKE '%a%' AND GENDER='K';
--SELECT * FROM CUSTOMERS WHERE NAMESURNAME LIKE '%Apaydýn' 
--SELECT * FROM CUSTOMERS WHERE NAME_='Yaþar' AND TOWN ='Payas';
--SELECT * FROM USERS
--SELECT * FROM CUSTOMERS WHERE NAME_ IN('Ahmet','Cengiz','Fatma') and CITY='Hatay' or SURNAME='Apaydýn' 
--Doðum yeri Lüleburgaz olan kýz öðrencilerin adýný, soyadýný, doðum yerini listeleyin
--SELECT NAME_,SURNAME,CITY,TOWN  FROM CUSTOMERS WHERE TOWN = 'Lüleburgaz' and GENDER ='K' AND NAME_='Fatma';
-- Adý E ile baþlayan, Yazýlým Mühendisliði bölümünde okuyan öðrencileri görüntüleyin
--SELECT * FROM CUSTOMERS WHERE NAMESURNAME LIKE 'E%' AND  AGE ='30';
 --Doðum yeri Edirne veya Çanakkale olan öðrencilerin bilgilerini görüntüleyin
 --SELECT * FROM CUSTOMERS where CITY='Edirne' or CITY='Çanakkale';
-- Select * from CUSTOMERS WHERE CITY IN('Edirne','Çanakkale')
--  Ders kodu 102 ve 105 olan dersleri alan öðrencilerin öðrenci numarasýný, ders kodunu ve notlarýný listeleyin
--SELECT NAMESURNAME,NAME_,SURNAME INTO  AD_SOYAD FROM CUSTOMERS;
--SELECT * FROM CUSTOMERS ORDER BY NAME_ DESC
--SELECT * FROM  CUSTOMERS WHERE ID=260682
--Öðrencileri ada göre azalan olarak sýralayýn.
--DELETE FROM CUSTOMERS WHERE ID=2606823
-- Notlar tablosunu ders koduna göre azalan ve final sýnavýna göre artan olarak sýralayýn
--SELECT * FROM CUSTOMERS ORDER BY AGE DESC,NAME_ ASC
--DELETE FROM CUSTOMERS WHERE ID >=500
--Notlar tablosunu ders koduna göre azalan ve final sýnavýna göre artan olarak sýralayýn
--FAKULTE veritabanýndaki öðrenci tablosunda doðum yeri alaný sorgulandýðýnda kayýtlar tekrarlý (mükerrer) olarak listelenir.
--SELECT DISTINCT AGE  FROM  CUSTOMERS order by AGE DESC
--SELECT  NAMESURNAME AS ISIMSOYISIM FROM CUSTOMERS;
--SELECT CITY SEHIR  FROM CUSTOMERS;
--SELECT ISIMSOYISIM=NAMESURNAME FROM  CUSTOMERS
SELECT NAMESURNAME AS ADSOYAD,GENDER AS CINSIYET,CITY AS SEHIR ,BIRTHDATE AS 'DOÐUM TARÝHÝ' FROM CUSTOMERS;


