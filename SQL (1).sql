SELECT str(avg(satis_fiyat))+ 'TL' as 'ORTALAMA FÝYAT' FROM Urunler  where kategori_id  = 5
select * from urunler
--104 numaralý firmadan temin edilen ürünlerin sayýsý ve toplam alýþ fiyatý nedir
SELECT COUNT(*) as 'URUN SAYISI' ,sum(satis_fiyat)   FROM urunler  where urun_id = 104 
-- Markette alýþ fiyatý 20 TL ve üzerinde, kategori numarasý 4 olan ürünlerin sayýsý nedir
Select COUNT(*) from urunler where alis_fiyat >= 20 and kategori_id = 4 
--Ürünler tablosundaki ürünlerin kategorilerine göre toplam satýþ fiyatýný aþaðýdaki gibi  görüntüleyen SQL ifadesini yazalým
SELECT kategori_id,SUM(satis_fiyat) as 'TOPLAM FÝYAT' FROM urunler group by kategori_id 

--Fakülte veritabanýna göre Notlar tablosundaki her dersin genel not ortalamasýný aþaðýdaki gibi  gösteren SQL kodunu yazýn
SELECT ders_kodu, round(AVG(0.4*vize + final*0.6),0) as '0RTALAMA' FROM notlar GROUP BY ders_kodu 
select * from notlar
select floor(123.66)
select floor(-123.45)
select * from urunler
--Ürün kategorisine göre ortalama satýþ fiyatý 20 TL üzerinde olan kategorileri ekrandaki gibi listeleyen SQL ifadesini yazalým
SELECT kategori_id,AVG(satis_fiyat) as 'Ortalama Fiyat' FROM urunler group by kategori_id having AVG(satis_fiyat) > 20
--Fakülte veritabanýna göre öðrenci sayýsý 15 den fazla olan derslerin kodunu ve öðrenci sayýlarýný listeleyin
SELECT ders_kodu,COUNT(*) as 'Öðrençi Sayýsý' FROM notlar group by ders_kodu having COUNT(*) > 15
select * from notlar

CREATE TRIGGER trg_tablosilmeyiengelle
ON DATABASE
FOR DROP_TABLE
AS
PRINT 'Silme iþlemi iptal edildi'
ROLLBACK


DROP TABLE USERS 
DROP TRIGGER trg_tablosilmeyiengelle ON DATABASE


create trigger trg_tablosilmeyiengelle
on database 
for DROP_TABLE
AS 
PRINT 'Silme Ýþlemi Engellendi'
ROLLBACK


DISABLE TRIGGER trg_tablosilmeyiengelle ON DATABASE
ENABLE TRIGGER trg_tablosilmeyiengelle ON DATABASE



CREATE TRIGGER  trg_deneme
on USERS 
INSTEAD OF DELETE,INSERT
AS 
PRINT 'SÝLÝNEMEZ VEYA EKLENEMEZ'

DELETE FROM USERS WHERE ID=2


SELECT * FROM USERS




create database stok_takip1
use stok_takip1

create table  urunler(urun_no int primary key not null, urun_adi varchar(30) , stok_adedi int)
create table satis(satis_no int primary key not null, urun_no int )

INSERT INTO urunler(urun_no,urun_adi,stok_adedi) values(1,'KALEM',12)
INSERT INTO urunler(urun_no,urun_adi,stok_adedi) values(2,'SÝLGÝ',20)
INSERT INTO urunler(urun_no,urun_adi,stok_adedi) values(3,'KAÐIT',30)
INSERT INTO urunler(urun_no,urun_adi,stok_adedi) values(4,'DEFER',4)
INSERT INTO urunler(urun_no,urun_adi,stok_adedi) values(5,'CANTA',8)
 

 SELECT * FROM urunler
 select * from satis
 ALTER TABLE satis
ADD adet int;

create trigger trg_sat
on satis
for insert
as
DECLARE @satilan_urun_no int
SELECT @satilan_urun_no=urun_no FROM INSERTED
UPDATE urunler SET stok_adedi=stok_adedi-1 
WHERE urun_no=@satilan_urun_no

CREATE PROCEDURE ogrenci_ekleme
    @ogr_no bigint,
    @adi varchar(25),
    @soyadi varchar(20),
    @dogum_yeri varchar(50),
    @dogum_tar date,
    @cinsiyet bit,
    @adres varchar(max) = NULL,
    @telefon varchar(11) = NULL,
    @bol_no int
AS
BEGIN
    -- Kaydýn tabloda olup olmadýðýný kontrol et
    IF EXISTS (SELECT 1 FROM ogrenci WHERE ogr_no = @ogr_no)
    BEGIN
        PRINT 'Sistemde öðrenci mevcut, ekleme yapýlamaz.';
    END
    ELSE
    BEGIN
        -- Kaydý ekle
        INSERT INTO ogrenci (ogr_no, adi, soyadi, dogum_yeri, dogum_tar, cinsiyet, adres, telefon, bol_no)
        VALUES (@ogr_no, @adi, @soyadi, @dogum_yeri, @dogum_tar, @cinsiyet, @adres, @telefon, @bol_no);
        
        PRINT 'Kayýt baþarýyla eklendi.';
    END
END;
EXEC ogrenci_ekleme
    @ogr_no = 12345,
    @adi = 'Ahmet',
    @soyadi = 'Yýlmaz',
    @dogum_yeri = 'Ýstanbul',
    @dogum_tar = '2000-01-01',
    @cinsiyet = 1,
    @adres = 'Ýstanbul',
    @telefon = '5555555555',
    @bol_no = 1;






USE [NorthwindTR]

-- fiyat_degisimleri tablosunu oluþturma
CREATE TABLE fiyat_degisimleri (
    urun_kodu INT,
    eski_fiyat MONEY,
    yeni_fiyat MONEY,
    guncelleme_tarihi DATETIME
);

-- trg_fiyat_guncelleme tetikleyicisini oluþturma
CREATE TRIGGER trg_fiyat_guncelleme
ON Products -- Ürünler tablosuna uygun þekilde deðiþtirin
AFTER UPDATE
AS
BEGIN
    IF UPDATE(UnitPrice)
    BEGIN
        -- Güncellenen fiyatý fiyat_degisimleri tablosuna ekleme
        INSERT INTO fiyat_degisimleri (urun_kodu, eski_fiyat, yeni_fiyat, guncelleme_tarihi)
        SELECT ProductID, deleted.UnitPrice, inserted.UnitPrice, GETDATE()
        FROM deleted
        INNER JOIN inserted ON deleted.ProductID = inserted.ProductID;
    END
END;


CREATE TRIGGER trg_fiyat_guncelleme
ON Urunler
AFTER UPDATE
AS
BEGIN
    IF UPDATE(BirimFiyati)
    BEGIN
        -- Güncellenen fiyatý fiyat_degisimleri tablosuna ekleme
        INSERT INTO fiyat_degisimleri (urun_kodu, eski_fiyat, yeni_fiyat, guncelleme_tarihi)
        SELECT UrunID, deleted.BirimFiyati, inserted.BirimFiyati, GETDATE()
        FROM deleted
        INNER JOIN inserted ON deleted.UrunID = inserted.UrunID;
    END
END;






USE [NorthwindTR]

-- fiyat_degisimleri tablosunu oluþturma
CREATE TABLE fiyat_degisimleri (
    urun_kodu INT,
    eski_fiyat MONEY,
    yeni_fiyat MONEY,
    guncelleme_tarihi DATETIME
);


CREATE TRIGGER trg_fiyat_guncelleme
ON Urunler
AFTER UPDATE
AS
BEGIN
    IF UPDATE(BirimFiyati)
    BEGIN
        -- Güncellenen fiyatý fiyat_degisimleri tablosuna ekleme
        INSERT INTO fiyat_degisimleri (urun_kodu, eski_fiyat, yeni_fiyat, guncelleme_tarihi)
        SELECT Urunler.UrunID, deleted.BirimFiyati, inserted.BirimFiyati, GETDATE()
        FROM deleted
        INNER JOIN inserted ON deleted.UrunID = inserted.UrunID
        INNER JOIN Urunler ON deleted.UrunID = Urunler.UrunID;
    END
END;






USE [NorthwindTR]
GO

-- sp_tedarikci_ekle saklý prosedürünü oluþturma
CREATE PROCEDURE sp_tedarikci_ekle
    @SirketAdi NVARCHAR(100),
    @MusteriAdi NVARCHAR(100),
    @MusteriUnvani NVARCHAR(100),
    @Adres NVARCHAR(100),
    @Sehir NVARCHAR(100),
    @Bolge NVARCHAR(100),
    @PostaKodu NVARCHAR(10),
    @Ulke NVARCHAR(100),
    @Telefon NVARCHAR(20),
    @Faks NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Ayný þirket adýna sahip tedarikçi var mý kontrol etme
    IF EXISTS (SELECT 1 FROM Tedarikciler WHERE SirketAdi = @SirketAdi)
    BEGIN
        -- Var olan tedarikçiyi güncelleme
        UPDATE Tedarikciler
        SET MusteriAdi = @MusteriAdi,
            MusteriUnvani = @MusteriUnvani,
            Adres = @Adres,
            Sehir = @Sehir,
            Bolge = @Bolge,
            PostaKodu = @PostaKodu,
            Ulke = @Ulke,
            Telefon = @Telefon,
            Faks = @Faks
        WHERE SirketAdi = @SirketAdi;
    END
    ELSE
    BEGIN
        -- Yeni tedarikçiyi ekleme
        INSERT INTO Tedarikciler (SirketAdi, MusteriAdi, MusteriUnvani, Adres, Sehir, Bolge, PostaKodu, Ulke, Telefon, Faks)
        VALUES (@SirketAdi, @MusteriAdi, @MusteriUnvani, @Adres, @Sehir, @Bolge, @PostaKodu, @Ulke, @Telefon, @Faks);
    END
END;
GO




USE [NorthwindTR]
GO

-- firma_urun_satis kullanýcý tanýmlý fonksiyonunu oluþturma
CREATE FUNCTION firma_urun_satis
(
    @SirketAdi NVARCHAR(100)
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        P.UrunAdi,
        SUM(SD.Miktar * (1 - SD.Indirim)) AS ToplamSatis
    FROM
        Satislar AS S
        JOIN SatisDetaylari AS SD ON S.SatisID = SD.SatisID
        JOIN Urunler AS P ON SD.UrunID = P.UrunID
        JOIN Tedarikciler AS T ON P.TedarikciID = T.TedarikciID
    WHERE
        T.SirketAdi = @SirketAdi
    GROUP BY
        P.UrunAdi
);
GO










USE [NorthwindTR]
GO

-- firma_urun_satis kullanýcý tanýmlý fonksiyonunu oluþturma
CREATE FUNCTION firma_urun_satis
(
    @SirketAdi NVARCHAR(100)
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        P.UrunAdi,
        SUM(S.Miktar * (1 - S.Indirim)) AS ToplamSatis
    FROM
        SatisDetaylari AS S
        JOIN Urunler AS P ON S.UrunID = P.UrunID
        JOIN Tedarikciler AS T ON P.TedarikciID = T.TedarikciID
    WHERE
        T.SirketAdi = @SirketAdi
    GROUP BY
        P.UrunAdi
);
GO






USE [NorthwindTR]
GO

-- firma_urun_satis kullanýcý tanýmlý fonksiyonunu oluþturma
CREATE FUNCTION firma_urun_satis
(
    @SirketAdi NVARCHAR(100)
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        P.UrunAdi,
        SUM(S.Miktar * (1 - S.Indirim)) AS ToplamSatis
    FROM
        Satislar AS SL
        INNER JOIN SatisDetaylari AS S ON SL.SatisID = S.SatisID
        INNER JOIN Urunler AS P ON S.UrunID = P.UrunID
        INNER JOIN Tedarikciler AS T ON P.TedarikciID = T.TedarikciID
    WHERE
        T.SirketAdi = @SirketAdi
    GROUP BY
        P.UrunAdi
);
GO









USE [NorthwindTR]
GO

-- firma_urun_satis kullanýcý tanýmlý fonksiyonunu oluþturma
CREATE FUNCTION firma_urun_satis
(
    @SirketAdi NVARCHAR(100)
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        P.UrunAdi,
        SUM(S.Miktar * (1 - S.Indirim)) AS ToplamSatis
    FROM
        Satislar AS SL
        INNER JOIN [Satis Detaylari] AS S ON SL.SatisID = S.SatisID
        INNER JOIN Urunler AS P ON S.UrunID = P.UrunID
        INNER JOIN Tedarikciler AS T ON P.TedarikciID = T.TedarikciID
    WHERE
        T.SirketAdi = @SirketAdi
    GROUP BY
        P.UrunAdi
);
GO












USE [NorthwindTR]
GO

-- firma_urun_satis kullanýcý tanýmlý fonksiyonunu oluþturma
CREATE FUNCTION firma_urun_satis
(
    @SirketAdi NVARCHAR(100)
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        P.UrunAdi,
        SUM(S.Miktar * (1 - S.IndirimOrani)) AS ToplamSatis
    FROM
        Satislar AS SL
        INNER JOIN [Satis Detaylari] AS S ON SL.SatisID = S.SatisID
        INNER JOIN Urunler AS P ON S.UrunID = P.UrunID
        INNER JOIN Tedarikciler AS T ON P.TedarikciID = T.TedarikciID
    WHERE
        T.SirketAdi = @SirketAdi
    GROUP BY
        P.UrunAdi
);
GO









USE [NorthwindTR]
GO

-- firma_urun_satis kullanýcý tanýmlý fonksiyonunu oluþturma
CREATE FUNCTION firma_urun_satis1
(
    @SirketAdi NVARCHAR(100)
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        P.UrunAdi,
        SUM(S.Miktar * (1 - S.[Ýndirim])) AS ToplamSatis
    FROM
        Satislar AS SL
        INNER JOIN [Satis Detaylari] AS S ON SL.SatisID = S.SatisID
        INNER JOIN Urunler AS P ON S.UrunID = P.UrunID
        INNER JOIN Tedarikciler AS T ON P.TedarikciID = T.TedarikciID
    WHERE
        T.SirketAdi = @SirketAdi
    GROUP BY
        P.UrunAdi
);
GO


select * from firma_urun_satis('Bigfoot Breweries')


CREATE FUNCTION firma_urun_satis (@firma NVARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT
        Firma.FirmaAdi AS Firma,
        Urunler.UrunAdi AS UrunAdi,
        CASE
            WHEN Urunler.BirimFiyati * (1 - (Urunler.IndirimOrani / 100)) > 0 THEN Urunler.BirimFiyati * (1 - (Urunler.IndirimOrani / 100))
            ELSE Urunler.BirimFiyati
        END AS Fiyat
    FROM
        Urunler
    JOIN
        Tedarikciler ON Urunler.TedarikciID = Tedarikciler.TedarikciID
    JOIN
        Firma ON Tedarikciler.FirmaID = Firma.FirmaID
    WHERE
        Firma.FirmaAdi = @firma
);






USE [NorthwindTR]
GO

-- firma_urun_satis kullanýcý tanýmlý fonksiyonunu oluþturma
CREATE FUNCTION firma_urun_satis1
(
    @Firma NVARCHAR(100)
)
RETURNS TABLE
AS
RETURN
(
    SELECT P.UrunAdi, (P.BirimFiyati - P.BirimFiyati * P.IndirimOrani) AS Fiyat
    FROM Urunler AS P
    INNER JOIN Tedarikciler AS S ON P.TedarikciID = S.TedarikciID
    WHERE S.SirketAdi = @Firma
)







CREATE FUNCTION firma_urun_satis2
(
    @Firma NVARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        Firma = @Firma,
        UrunAdi = P.UrunAdi,
        Fiyat = P.BirimFiyati * (1 - ISNULL(P.IndirimOrani, 0)),
        ToplamSatis = SUM(S.Miktar * (P.BirimFiyati * (1 - ISNULL(P.IndirimOrani, 0))))
    FROM
        [Satis Detaylari] S
        INNER JOIN Urunler P ON S.UrunID = P.UrunID
        INNER JOIN Tedarikciler T ON P.TedarikciID = T.TedarikciID
    WHERE
        T.SirketAdi = @Firma
    GROUP BY
        P.UrunAdi,
        P.BirimFiyati,
        P.IndirimOrani
)





CREATE FUNCTION firma_urun_satis2
(
    @Firma NVARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        Firma = @Firma,
        UrunAdi = P.UrunAdi,
        Fiyat = P.BirimFiyati * (1 - ISNULL(P.Indirim, 0)),
        ToplamSatis = SUM(S.Miktar * (P.BirimFiyati * (1 - ISNULL(P.Indirim, 0))))
    FROM
        [Satis Detaylari] S
        INNER JOIN Urunler P ON S.UrunID = P.UrunID
        INNER JOIN Tedarikciler T ON P.TedarikciID = T.TedarikciID
    WHERE
        T.SirketAdi = @Firma
    GROUP BY
        P.UrunAdi,
        P.BirimFiyati,
        P.Indirim
)











CREATE FUNCTION firma_urun_satis2
(
    @Firma NVARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        Firma = @Firma,
        UrunAdi = P.UrunAdi,
        Fiyat = P.BirimFiyati * (1 - ISNULL(P.Indirim, 0)),
        ToplamSatis = SUM(S.Miktar * (P.BirimFiyati * (1 - ISNULL(P.Indirim, 0))))
    FROM
        [Satis Detaylari] S
        INNER JOIN Urunler P ON S.UrunID = P.UrunID
        INNER JOIN Tedarikciler T ON P.TedarikciID = T.TedarikciID
    WHERE
        T.SirketAdi = @Firma
    GROUP BY
        P.UrunAdi,
        P.BirimFiyati,
        P.Indirim
)











CREATE FUNCTION firma_urun_satis (@firma NVARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT
  [dbo].[Tedarikciler].SirketAdi AS Firma,
        Urunler.UrunAdi AS UrunAdi,
        CASE
            WHEN Urunler.BirimFiyati * (1 - (Urunler.IndirimOrani / 100)) > 0 THEN Urunler.BirimFiyati * (1 - (Urunler.IndirimOrani / 100))
            ELSE Urunler.BirimFiyati
        END AS Fiyat
    FROM
        Urunler
    JOIN
        Tedarikciler ON Urunler.TedarikciID = Tedarikciler.TedarikciID
    JOIN
        Firma ON Tedarikciler.FirmaID = Firma.FirmaID
    WHERE
        Firma.FirmaAdi = @firma
);
