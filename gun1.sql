-- INSERT Formülü:
-- DML:

-- INSERT into <TABLO ADI> (<Kolon1>,<Kolon2>,<KolonN>) values (<Deger1>,<Deger2>,<Deger3>)
INSERT into Products (ProductName,UnitPrice) values ('Keçiboynuzu Pekmezi',150.5)

SELECT * FROM Products

-- UPDATE 
-- UPDATE <TABLO ADI> SET <Kolon1> = <Deger1>, <Kolon2>=<Deger2>, <KolonN>=<DegerN>  WHERE <Satýr Kriteri>
   UPDATE Products SET UnitPrice = 160.99 WHERE ProductID = 78

-- DELETE FROM <TabloAdi> WHERE <Kriter>

SELECT 
  CustomerId, CompanyName,City, Country, Phone, Fax
FROM Customers  WHERE Country = 'Germany' AND Fax is NOT NULL

SELECT 
 CompanyName,
 Address + ' ' +  City + ' ' + Country  'Adres Bilgileri', Phone, Fax, PostalCode
FROM Customers

/*
  1. Ne yapmak istediðine karar ver (INSERT, UPDATE, DELETE, SELECT)
  2. Hangi tablo(lar) ile çalýþmak istediðine karar ver.
  3. Hangi kolonlarý görmek istiyorsun?
  4. Varsa satýr kriteri
  5. Ýhtiyaç varsa grupla
  6. Sýrala
*/
--Fiyatý 50'den pahalý ve hala satýlan ürünler:
SELECT
   ProductName, UnitPrice, UnitsInStock
FROM Products
WHERE UnitPrice>50 AND Discontinued != 'True' AND UnitsInStock > 50


SELECT
   ProductName +' ' + CAST(UnitPrice AS NCHAR(6))
FROM Products
WHERE ProductName LIKE 'C%'

SELECT UnitPrice FROM 
Products WHERE UnitPrice LIKE '1%'

SELECT
   ProductName
FROM Products
WHERE ProductName LIKE '__A%'

--Adýnda "RESTAURANT" olan müþterilerim:
SELECT
  *
FROM Customers
WHERE CompanyName LIKE '%RESTAURANT%'

SELECT CompanyName,Country
FROM Customers WHERE Country = 'Germany' 
                   OR Country ='Mexico'
				   OR Country ='UK'   
				   OR Country ='Sweden'
ORDER BY Country

SELECT  CompanyName,Country
FROM Customers WHERE Country IN ('Germany','Mexico','UK','Sweden')                
ORDER BY Country

SELECT 
   ProductID, ProductName
FROM Products
WHERE ProductID BETWEEN 1 AND 10

SELECT 
   ProductID, ProductName
FROM Products
WHERE ProductName BETWEEN 'A' AND 'F'

SELECT
   ProductName, UnitPrice, UnitsInStock
FROM Products
ORDER BY UnitPrice DESC, UnitsInStock ASC

--Scalar Functions
SELECT UPPER('türkay')
SELECT GETDATE()
SELECT MONTH('01.07.1980')
SELECT LOWER('BÜYÜK')
        
SELECT UPPER(FirstName + ' ' + LastName), 
       YEAR(GETDATE()) - YEAR(BirthDate) as age, 
	   YEAR(HireDate) - YEAR(BirthDate) as 'hireAge'  
FROM Employees
ORDER BY age

SELECT SUBSTRING('Softtech',2,5)


--Çalýþanlarýmýn adýnýn ilk harfini ve soyadýný tamamýný BÜYÜK harfli görmek istiyorum:
--T.ÜRKMEZ
SELECT 
  SUBSTRING(FirstName,1,1)+'.'+LastName
FROM Employees

-- Eðer gerekirse, scalar function'lar WHERE kriterinde deðer üretmek için kullanýlabilirler.
SELECT *
FROM Employees WHERE FirstName LIKE (SUBSTRING('Ali',1,1))+'%'

--1998 yýlýna ait sipariþler:
SELECT OrderID, CONVERT(nvarchar(50), OrderDate,106) FROM Orders WHERE YEAR(OrderDate) =1998

--Aggregate Functions
-- Northwind'de ortalama ürün fiyatýmýz nedir?
SELECT 
  AVG(UnitPrice)
FROM Products

--Tüm ürünlerin stok toplamý nedir?
SELECT
   SUM(UnitsInStock)
FROM Products

-- Þimdiye kadar kaç adet sipariþ aldýk?
SELECT 
 COUNT(*)
FROM Orders
--Ülkesi 'Spain' olan kaç müþterim?
-- Ýspanya'da toplam kaç müþterimiz var?
SELECT
   COUNT(CustomerID)
FROM Customers where Country = 'UK'

--En pahalý ürün fiyatý:
SELECT MAX(UnitPrice) FROM Products

--En pahalý ürünün (600) adý ve fiyatý:
SELECT ProductName, UnitPrice FROM Products 
                              WHERE UnitPrice = (SELECT MAX(UnitPrice) FROM Products)

--Ortalama fiyatýn altýndaki ürünler:
SELECT ProductName, UnitPrice FROM Products 
                              WHERE UnitPrice < (SELECT AVG(UnitPrice) FROM Products)

-- Þöyle bir tablo istiyorum: Ülke adý yanýnda o ülkede kaç müþterimiz olduðu yazsýn.
--Ülke		M.Sayisi
--Spain		5
--UK		7
SELECT 
  Country, COUNT(CustomerID) as MusteriSayisi
FROM Customers
GROUP BY Country
ORDER BY MusteriSayisi DESC

--Hangi numaralý sipariþte indirim dahil toplam ne kadar ödenmiþ?

SELECT 
  OrderId, ROUND(SUM(UnitPrice * Quantity * (1-Discount)),2)
FROM [Order Details]
GROUP BY OrderID

-- 1000 $'dan fazla tutan sipariþleri görmek istiyorum.
SELECT 
  OrderId, ROUND(SUM(UnitPrice * Quantity * (1-Discount)),2)
FROM [Order Details]
GROUP BY OrderID
HAVING ROUND(SUM(UnitPrice * Quantity * (1-Discount)),2) > 1000
-- WHERE yantümcesi sadece TABLODA FÝZÝKSEL OLARAK BULUNAN VERÝYÝ Filtreler.
-- Eðer, SUM,AVG,COUNT,MAX gibi aggrgate fonksiyonlarýn hessapladýðý bir deðeri filtreliyorsanýz
-- Ýhtiyacýnýz olan kelime HAVING'dir.


SELECT 
  OrderId, SUM( UnitPrice * Quantity)
FROM [Order Details]
--WHERE UnitPrice>100
GROUP BY OrderID
HAVING SUM( UnitPrice * Quantity) > 1000

--JOIN ile tablo birleþtirme:

SELECT ProductName, CategoryName, 'https://www.google.com/search?q='+ProductName
FROM Products  JOIN Categories
     ON Products.CategoryID = Categories.CategoryID


SELECT Orders.OrderID,
       Shippers.CompanyName as 'Kargo Firmasi',
	   Employees.FirstName, Employees.LastName,
	   Customers.CompanyName Musteri	   
FROM Orders INNER JOIN Employees 
     ON Orders.EmployeeID = Employees.EmployeeID
	 JOIN Customers
	 ON Orders.CustomerID = Customers.CustomerID
	 JOIN Shippers
	 ON Shippers.ShipperID = Orders.ShipVia


	 SELECT Orders.OrderID,
       Shippers.CompanyName as 'Kargo Firmasi',
	   Employees.FirstName, Employees.LastName,
	   Customers.CompanyName Musteri	   
FROM Customers INNER JOIN Orders
     ON Orders.CustomerID = Customers.CustomerID
	 JOIN Employees
	 ON Orders.EmployeeID = Employees.EmployeeID
	 JOIN Shippers
	 ON Shippers.ShipperID = Orders.ShipVia

-- Hangi ürün, hangi kategoride ve hangi tedarikçi firma tarafýndan saðlanýyor?
SELECT 
  p.ProductName, p.UnitPrice, s.CompanyName, c.CategoryName
FROM Products as p JOIN Categories as c
  ON p.CategoryID = c.CategoryID
JOIN Suppliers as s
ON p.SupplierID = s.SupplierID


--8 Tablolu JOIN

SELECT
  o.OrderID,
  c.CompanyName,
  e.FirstName + ' ' + e.LastName Employee,
  s.CompanyName Shipper,
  sp.CompanyName Supplier,
  ca.CategoryName,
  p.ProductName,
  od.Quantity,
  od.UnitPrice,
  od.Quantity * od.UnitPrice Total
FROM Orders o JOIN Customers c
ON o.CustomerID = c.CustomerID
JOIN Shippers s
ON o.ShipVia = s.ShipperID
JOIN Employees e
ON o.EmployeeID = e.EmployeeID
JOIN [Order Details] od
ON od.OrderID = o.OrderID
JOIN Products p
ON p.ProductID = od.ProductID
JOIN Categories ca
ON ca.CategoryID = p.CategoryID
JOIN Suppliers sp
ON p.SupplierID = sp.SupplierID

--Hangi ülkenin hangi þehrine toplam kaç dolarlýk satýþ yapmýþýz?
SELECT
 c.Country, c.City, SUM(od.Quantity * od.UnitPrice) ToplamSatis
FROM Customers c JOIN Orders o
   on c.CustomerID = o.CustomerID
   JOIN [Order Details] od 
   ON od.OrderID = o.OrderID
GROUP BY c.Country, c.City
ORDER BY Country ASC, City

INSERT into Categories (CategoryName,Description) values ('Þerbetli Tatlý','Türkiye '' ye özgü þerbetli tatlýlar')

SELECT * FROM Categories

INSERT into Products (ProductName, UnitPrice) values ('Tulumba Tatlýsý',600)

--Kategorisi belirtilmemiþ ürünleri getir
SELECT 
   CategoryName, ProductName
FROM Categories RIGHT JOIN Products
     ON Products.CategoryID = Categories.CategoryID
WHERE CategoryName is NULL
--Hem kategorisi olmayan ürünler hem de altýnda ürün olmayan kategoriler
SELECT 
   CategoryName, ProductName
FROM Categories FULL OUTER JOIN Products
     ON Products.CategoryID = Categories.CategoryID
WHERE CategoryName is NULL or ProductName is NULL

INSERT into Products (ProductName,CategoryID) values ('Yok',15)

--Hangi çalýþan, hangi çalýþana rapor veriyor?

SELECT 
   Calisan.FirstName + ' ' + Calisan.LastName 'Çalýþan',
   Mudur.FirstName + ' ' + Mudur.LastName 'Müdür'
FROM Employees as Calisan LEFT JOIN Employees as Mudur
on Calisan.ReportsTo = Mudur.EmployeeID

SELECT 
  FirstName, ReportsTo
FROM Employees

SELECT 
   sub.Ad, main.Ad
FROM SubCategories sub LEFT JOIN SubCategories main
    ON sub.UstKategori = main.Id


SELECT 
   CategoryName, COUNT(ProductID)
FROM Products RIGHT JOIN Categories
ON Products.CategoryID = Categories.CategoryID
GROUP BY CategoryName

SELECT COUNT(CustomerID) FROM Customers
SELECT COUNT(DISTINCT CustomerID) FROM Orders

--Müþterilerin tamamýný ve eðer sipariþ vermiþlerse, toplam kaç sipariþ verdiklerini
--görmek istiyorum
--Alternatif 1:
SET STATISTICS TIME ON
SET STATISTICS IO ON
SELECT CompanyName, COUNT(OrderID) as 'ToplamSiparis'
FROM Customers LEFT OUTER JOIN Orders
     on Customers.CustomerID = Orders.CustomerID
GROUP BY CompanyName
HAVING COUNT(OrderID) = 0
--Alternatif 2:
SELECT CompanyName, OrderID 
FROM Customers LEFT OUTER JOIN Orders
     on Customers.CustomerID = Orders.CustomerID
WHERE OrderID is NULL
--Alternatif 3:
SELECT CustomerID, CompanyName
from Customers as c WHERE CustomerID NOT IN 
(SELECT DISTINCT CustomerID FROM Orders WHERE CustomerID=c.CustomerID)

SET STATISTICS TIME Off
SET STATISTICS IO OFF

SELECT COUNT(*) FROM Orders
SELECT COUNT(*) FROM [Order Details]

SELECT * FROM Orders CROSS JOIN [Order Details]

SELECT name
FROM sys.columns
WHERE object_id = OBJECT_ID('dbo.Orders'); -- Include schema name

-- Hangi kategoride kaç ürün var?

SELECT
  CategoryName, COUNT(ProductID) as Adet
FROM Categories LEFT JOIN Products
ON Categories.CategoryID = Products.CategoryID
GROUP BY CategoryName

SELECT
  CategoryName, (SELECT COUNT(ProductId) FROM Products WHERE CategoryID=c.CategoryID )
FROM Categories as c

--Þirketimiz, hangi yýlýn hangi ayýnda ne kadar ciro yapmýþ?
/*
  Ocak  1998    250000
  Þubat 1998    30000

 
*/
SELECT 
   SUM(x.Volume)
FROM
(
  SELECT 
	YEAR(OrderDate) as 'Year',
	MONTH(OrderDate) as 'Month',
	SUM(od.Quantity * od.UnitPrice) as 'Volume'
  FROM Orders o JOIN [Order Details] od
  ON o.OrderID = od.OrderID
  GROUP BY YEAR(OrderDate), MONTH(OrderDate)
) as x
WHERE x.Year =1998 AND x.Month=5

--VIEW

CREATE VIEW VolumeByDate
AS
 SELECT 
	YEAR(OrderDate) as 'Year',
	MONTH(OrderDate) as 'Month',
	SUM(od.Quantity * od.UnitPrice) as 'Volume'
  FROM Orders o JOIN [Order Details] od
  ON o.OrderID = od.OrderID
  GROUP BY YEAR(OrderDate), MONTH(OrderDate)


SELECT * FROM VolumeByDate WHERE Year = 1997 AND Month = 3

SELECT * FROM VolumeByDate
ORDER BY Year DESC, Month ASC


CREATE VIEW AktifUrunler
AS
SELECT
  ProductName, UnitPrice
FROM Products WHERE Discontinued != 1

SELECT * FROM AktifUrunler

GO

ALTER VIEW AktifUrunler
as
SELECT
  ProductName, UnitPrice, QuantityPerUnit
FROM Products WHERE Discontinued != 1

ALTER VIEW DetayliSiparisRaporu
WITH SCHEMABINDING
AS
SELECT
  o.OrderID,
  o.OrderDate,
  c.CompanyName,
  e.FirstName + ' ' + e.LastName Employee,
  s.CompanyName Shipper, 
  SUM(od.Quantity * od.UnitPrice) Total,
  COUNT_BIG(*) rc -- Add this line
FROM dbo.Orders o JOIN dbo.Customers c
ON o.CustomerID = c.CustomerID
JOIN dbo.Shippers s
ON o.ShipVia = s.ShipperID
JOIN dbo.Employees e
ON o.EmployeeID = e.EmployeeID
JOIN dbo.[Order Details] od
ON od.OrderID = o.OrderID
GROUP BY  o.OrderID,
  o.OrderDate,
  c.CompanyName,
  e.FirstName + ' ' + e.LastName,
  s.CompanyName


SELECT Shipper, COUNT(OrderId) FROM DetayliSiparisRaporu
GROUP BY Shipper

SELECT Employee, SUM(UnitPrice * Quantity) as 'Satýþ' FROM DetayliSiparisRaporu
GROUP BY Employee
ORDER BY Satýþ DESC


SELECT *
FROM Products WHERE UnitPrice> 50

SELECT * FROM DetayliSiparisRaporu
ORDER BY Employee

--Bir tabloda en fazla 1 Clustered Index olabilir.
--Geri kalan index türü NonClustered olmalý.

CREATE UNIQUE CLUSTERED INDEX IX_Category ON dbo.DetayliSiparisRaporu
(
  OrderId
  --ProductName DESC Eðer gerekirse, azalan (DESC) ya da artan (ASC) biçiminde non-leaf sýralamasý yönetilebilir.
)

SELECT * FROM  dbo.DetayliSiparisRaporu  WHERE OrderID = 10250

SELECT kaynak.TABLE_NAME 'KaynakTablo', 
       kaynak.COLUMN_NAME 'KaynakKolon', 
	   kaynak.DATA_TYPE 'KaynakVeriTipi',
	   hedef.TABLE_NAME 'Eþleþen Tablo',
	   hedef.COLUMN_NAME 'Eþleþen kolon'
FROM INFORMATION_SCHEMA.COLUMNS as kaynak
INNER JOIN INFORMATION_SCHEMA.COLUMNS as hedef
    ON kaynak.COLUMN_NAME = hedef.COLUMN_NAME
	AND kaynak.DATA_TYPE = hedef.DATA_TYPE
	   
WHERE kaynak.TABLE_NAME = 'Products'
    AND hedef.TABLE_NAME != 'Products'


SELECT * FROM	(SELECT 
	   ROW_NUMBER() OVER (ORDER BY OrderDate DESC) as RowNum , 
	   OrderID,CustomerID, OrderDate
	FROM Orders) as x
WHERE x.RowNum = 3


		SELECT 
	   ROW_NUMBER() OVER (
	      PARTITION BY CustomerID
		  ORDER BY OrderDate ASC
	   ) as RowNum , 
	   OrderID,CustomerID, OrderDate
	FROM Orders 

-- Her müþterinin, son sipariþlerini görmek istiyorum:
SELECT *
FROM
 (
 SELECT ROW_NUMBER() OVER (
         Partition BY CustomerID
		 ORDER BY OrderDate DESC
  ) as RN, OrderID, CustomerId, OrderDate
  FROM Orders) Ranked 
WHERE RN =1

--Row_Number: Result set içindeki sanal satýr sayýsýný fiziksel hale getiren bir Window Function'dur. Böylece,
--satýr numarasýna eriþebilir ve sorgulama yapabilirsiniz.

SELECT
  ProductName, UnitsInStock, State= CASE 
                                           WHEN UnitsInStock =0 THEN 'Yok'
										   WHEN UnitsInStock < 50 then 'Kritik'
										   Else 'Yeterli'
										 END 
FROM Products 
ORDER BY UnitsInStock desc


USE AdventureWorks2022;
GO

--SELECT ProductNumber,
--    Name,
--    "Price Range" = CASE
--        WHEN ListPrice = 0 THEN 'Mfg item - not for resale'
--        WHEN ListPrice < 50 THEN 'Under $50'
--        WHEN ListPrice >= 50 AND ListPrice < 250 THEN 'Under $250'
--        WHEN ListPrice >= 250 AND ListPrice < 1000 THEN 'Under $1000'
--        ELSE 'Over $1000'
--        END
--FROM Production.Product
--ORDER BY ProductNumber;
--GO