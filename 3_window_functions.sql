
-- RFM Scoring Using Window Functions

;WITH RFM AS (
    SELECT
        soh.CustomerID,
        DATEDIFF(
            DAY,
            MAX(soh.OrderDate),
            '20140630'
        ) AS Recency,
        COUNT(DISTINCT soh.SalesOrderID) AS Frequency,
        SUM(sod.LineTotal) AS Monetary
    FROM Sales.SalesOrderHeader AS soh
    INNER JOIN Sales.SalesOrderDetail AS sod
        ON soh.SalesOrderID = sod.SalesOrderID
    GROUP BY soh.CustomerID
)

SELECT
    CustomerID,
    Recency,
    Frequency,
    Monetary,

    6 - NTILE(5) OVER (
        ORDER BY Recency ASC
    ) AS R_Score,

    6 - NTILE(5) OVER (
        ORDER BY Frequency DESC
    ) AS F_Score,

    6 - NTILE(5) OVER (
        ORDER BY Monetary DESC
    ) AS M_Score

FROM RFM;

