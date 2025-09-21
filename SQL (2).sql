-------------------------------------------------------------------DATETIME FONKSIYONLARI-----------------------------------------------------
--DATEADD
DECLARE @TARIH AS DATETIME SET @TARIH='01.01.1999 17:02:21'

DECLARE @TARIH2 AS DATETIME SET @TARIH2=DATEADD(MONTH,6,@TARIH)                         --EKLEME YAPAR
DECLARE @TARIH3 AS DATETIME SET @TARIH3=DATEADD(DAY,6,@TARIH)                         --YIL EKLEMEK ÝCÝN YEAR,AY EKLEMEK ÝCÝN MONTH,HAFTA EKLEMEK ÝCÝN WEEK,
SELECT @TARIH,@TARIH2,@TARIH3                                                         --GÜN EKLEMEK ÝCÝN DAY, SAAT EKLEMEK ÝCÝN HOUR,DAKÝKA EKLEMEK ÝCÝN MINUTE,SANÝYE EKLEMEK ÝCÝN SECOND

--DATEDIFF

DECLARE @TARIH AS DATETIME SET @TARIH='11.05.1999 16:21:19 '
                                                                                          --ARADAKÝ FARKI ALIR
DECLARE @TARIH2 AS DATETIME SET @TARIH2='01.01.2010 12:02:21'
SELECT DATEDIFF(YEAR,@TARIH,@TARIH2)

--DATEFROMPARTS
DECLARE @TARIH AS DATETIME SET @TARIH=DATEFROMPARTS(2020,03,18)
SELECT @TARIH,DATEPART(DAY,@TARIH),DATEPART(WEEK,@TARIH)                                                            --UYGUN FORMATA DÖNÜÞTÜRÜR


--GETDATE()
DECLARE @TARIH AS DATE SET @TARIH='11.05.1999  '
SELECT DATEDIFF(YEAR,@TARIH,GETDATE())                                                              --ÞÝMDÝKÝ ZAMANI GETÝRÝR