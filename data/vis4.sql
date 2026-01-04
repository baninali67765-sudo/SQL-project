USE AdventureWorks2025

SELECT * FROM Sales.SalesOrderHeader

SELECT 
    YEAR(OrderDate) AS Orderyear,
    COUNT( DISTINCT s.SalesOrderID) AS Ordercount,
    SUM(TotalDue) AS TotalSales

FROM Sales.SalesOrderHeader s
GROUP BY YEAR(OrderDate)
ORDER BY Orderyear ASC


