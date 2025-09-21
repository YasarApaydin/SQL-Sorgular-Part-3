--REPLACE
--SELECT REPLACE('YASAR APAYDIN','YASAR','AHMET')




DECLARE @CUMLE AS VARCHAR(MAX)

SET @CUMLE='Bir paragrafýn baþlýðý konu ve ana düþünceyle doðrudan ilgilidir. Baþlýk,konu ve ana düþüncenin bir çeþit özetidir.Baþlýk paragrafýn tamamýný kapsar.
Paragrafýn baþlýðýný bulurken paragraf okunduktan sonra ilk ve son cümle tekrar okunmalýdýr.Bu cümleler genellikle konuyu ve ana düþünceyi verir.
Baþlýk ana düþünceyle özellikle de konuyla ilgilidir.'


DECLARE @LEN1 AS INT
SET @LEN1=LEN(@CUMLE)
DECLARE @LEN2 AS INT
 SET @CUMLE=REPLACE(@CUMLE,'ana','')
 set @LEN2=LEN(@CUMLE)
 SELECT (@LEN1-@LEN2)/LEN('ana')



                                           --SET @CUMLE=REPLACE(@CUMLE,'ana','baba')
















