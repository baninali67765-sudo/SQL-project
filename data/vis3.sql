USE AdventureWorks2025

SELECT * FROM Sales.SalesOrderHeader



SELECT
    FORMAT(DATEADD(month, DATEDIFF(month, 0, OrderDate), 0), 'yyyy-MM') AS SalesMonth,
    SUM(TotalDue) AS TotalSales


FROM Sales.SalesOrderHeader
WHERE OrderDate >= DATEADD(month, -12, GETDATE())
GROUP BY DATEADD(month, DATEDIFF(month, 0, OrderDate), 0)
ORDER BY SalesMonth ASC


