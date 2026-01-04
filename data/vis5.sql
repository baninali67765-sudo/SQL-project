USE AdventureWorks2025

SELECT * FROM Production.Product
SELECT * FROM Sales.SalesOrderDetail

SELECT 
    TOP 10
    pp.Name AS ProductName,
    COUNT( DISTINCT s.SalesOrderDetailID) AS Sales
FROM Production.Product pp
INNER JOIN Sales.SalesOrderDetail s ON pp.ProductID = s.ProductID
GROUP BY pp.Name
ORDER BY Sales DESC