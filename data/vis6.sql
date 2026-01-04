USE AdventureWorks2025

SELECT * FROM Sales.SalesTerritory
SELECT * FROM Sales.SalesOrderHeader
SELECT * FROM Sales.Customer

SELECT Name,TerritoryID, CountryRegionCode, SalesYTD FROM Sales.SalesTerritory
SELECT TotalDue,TerritoryID FROM Sales.SalesOrderHeader
SELECT TerritoryID, CustomerID FROM Sales.Customer

SELECT 
    st.CountryRegionCode  AS RegionName,
    COUNT(DISTINCT sc.CustomerID) AS CustomerCount,
    SUM(soh.TotalDue) AS Totalsales

FROM Sales.SalesTerritory st 
INNER JOIN Sales.SalesOrderHeader soh ON st.TerritoryID = soh.TerritoryID
INNER JOIN Sales.Customer sc ON soh.CustomerID = sc.CustomerID
GROUP BY st.CountryRegionCode
ORDER BY Totalsales DESC

