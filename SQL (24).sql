USE Northwind;
select * FROM  Employees--1
SELECT CompanyName,ContactName,Phone FROM Customers--2
SELECT * FROM Orders where ShippedDate='19961227'--3
SELECT * FROM Orders where ShipRegion='Essex'
SELECT * FROM Orders  WHERE DATEPART(YYYY,OrderDate)=1997 aNd CustomerID=' LILAS'--9
SELECT * FROM Orders WHERE ShipCountry='Italy' or ShipCountry='France' or ShipCountry='UK'--11

select * from Orders where CustomerID='KOENE' ORDER BY Freight DESC --13
SELECT * FROM Orders where Freight>100 and ShipCountry='Germany'--14
SELECT CompanyName,ContactName,ContactTitle,Address FROM Customers ORDER BY  CompanyName desc--15
SELECT CustomerID,ShipAddress,Freight,ShippedDate FROM Orders Order By OrderDate desc,Freight asc --16
SELECT DISTINCT ShipCountry ,*  FROM Orders --17
SELECT * FROM Customers