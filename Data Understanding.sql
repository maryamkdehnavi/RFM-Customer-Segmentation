
--Data Undestanding 

 
--Recency 
select CustomerID, SalesOrderID ,OrderDate
from Sales.SalesOrderHeader
order by OrderDate desc


--Frequency 
SELECT
    CustomerID,
    SalesOrderID
FROM Sales.SalesOrderHeader
ORDER BY CustomerID, SalesOrderID


--Monetary 
SELECT soh.CustomerID
      ,sod.SalesOrderID
      ,sod.LineTotal
FROM Sales.SalesOrderHeader as soh
INNER JOIN Sales.SalesOrderDetail as sod ON soh.SalesOrderID = sod.SalesOrderID
ORDER BY soh.CustomerID, sod.SalesOrderID


