
RFM Calculation 

--Recency
SELECT 
    CustomerID,
    MAX(OrderDate) AS LastOrderDate,
    DATEDIFF(day, MAX(OrderDate), '2014-06-30') AS Recency
FROM Sales.SalesOrderHeader
GROUP BY CustomerID
ORDER BY Recency asc


--Frequency
SELECT 
    CustomerID
   ,COUNT(SalesOrderID) AS Frequency
FROM 
    Sales.SalesOrderHeader
GROUP BY 
    CustomerID
ORDER BY 
    Frequency DESC


--Monetary
;WITH T AS (
    SELECT soh.CustomerID,
           sod.SalesOrderID,
           sod.LineTotal
    FROM Sales.SalesOrderHeader AS soh
    INNER JOIN Sales.SalesOrderDetail AS sod ON soh.SalesOrderID = sod.SalesOrderID
)
SELECT CustomerID,
       SUM(LineTotal) AS Monetary
FROM T
GROUP BY CustomerID
ORDER BY Monetary DESC
 



