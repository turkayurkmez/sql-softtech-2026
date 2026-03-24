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
                                        --   2026         -  1990     
SELECT UPPER(FirstName + ' ' + LastName), YEAR(GETDATE()) - YEAR(BirthDate) as age, YEAR(HireDate) - YEAR(BirthDate) as 'hireAge'  FROM Employees
ORDER BY age