SELECT p.Ad,p.Id,p.Sira
FROM Pozisyon p
LEFT JOIN SektorPozisyon s ON p.Id = s.PozisyonID
WHERE s.SektorID IS NULL  ORDER BY Sira;

SELECT p.Ad, p.Id, p.Sira, COUNT(*) AS TekrarSayisi
FROM Pozisyon p
LEFT JOIN SektorPozisyon s ON p.Id = s.PozisyonID
WHERE s.SektorID IS NULL
GROUP BY p.Ad, p.Id, p.Sira
HAVING COUNT(*) > 1;
Truncate Table SektorPozisyon

Select * from SektorPozisyon Where SektorID IS NULL 
Select * from SektorPozisyon 
select * from SektorPozisyon Where PozisyonID='3307B0CF-8811-4AED-ABDF-F632768F393A'
Select * from Pozisyon Where Id='C6EF734D-7518-428C-9792-556B7E1F05CF'
Select * from Sektor Where Id='602C51F9-A437-437D-93A9-2F790E31B2BB'

UPDATE SektorPozisyon
SET SektorID = (
    SELECT Id 
    FROM Sektor 
    WHERE Ad = 'Ýþ ve Yönetim'
)
WHERE PozisyonID = (
    SELECT Id 
    FROM Pozisyon 
    WHERE Ad = 'Belediye Baþkan Yardýmcýsý'
) 
AND SektorID IS NULL;

