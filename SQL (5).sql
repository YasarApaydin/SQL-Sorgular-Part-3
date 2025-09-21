use deneme
select * from customer
select CITY,COUNT(*)AS KÝÞÝSAYI,max(AGE) AS MAXYAÞ,AVG(AGE)AS YAÞORT,MIN(AGE) MÝNYAÞ FROM customer
group by CITY                        --Þehirlere Göre toplam Kiþi Sayýsýný,max yaþýve yaþ Ortalamasýný
select  CITY, MAX(AGE) AS YAÞLI FROM customer 
GROUP BY CITY                                          --Tablodaki Þehirleri ayný olan ama yaþý en büyük Olaný alan ve sehirlere gore kýyaslama yapma
ORDER BY MAX(AGE) DESC