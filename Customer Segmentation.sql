
-- Customer Segmentation
-- Simple and Specialized Segmentation
-- Reference Date: 2014-06-30

/*==================================================
  STEP 1: Calculate RFM Values and Scores
==================================================*/

;WITH RFM_Scores AS
(
    SELECT
        soh.CustomerID,

        DATEDIFF(
            DAY,
            MAX(soh.OrderDate),
            '20140630'
        ) AS Recency,

        COUNT(DISTINCT soh.SalesOrderID) AS Frequency,

        SUM(sod.LineTotal) AS Monetary,

        6 - NTILE(5) OVER (
            ORDER BY DATEDIFF(
                DAY,
                MAX(soh.OrderDate),
                '20140630'
            ) ASC
        ) AS R_Score,

        6 - NTILE(5) OVER (
            ORDER BY COUNT(DISTINCT soh.SalesOrderID) DESC
        ) AS F_Score,

        6 - NTILE(5) OVER (
            ORDER BY SUM(sod.LineTotal) DESC
        ) AS M_Score

    FROM Sales.SalesOrderHeader AS soh

    INNER JOIN Sales.SalesOrderDetail AS sod
        ON soh.SalesOrderID = sod.SalesOrderID

    GROUP BY soh.CustomerID
),

/*==================================================
  STEP 2: Simple Customer Segmentation
==================================================*/

Simple_Cluster AS
(
    SELECT
        *,
        CASE
            WHEN R_Score >= 4
             AND F_Score >= 4
             AND M_Score >= 4
                THEN 'High Value'

            WHEN R_Score >= 3
             AND F_Score >= 3
             AND M_Score >= 3
                THEN 'Medium Value'

            WHEN R_Score <= 2
             AND F_Score <= 2
             AND M_Score <= 2
                THEN 'Low Value'

            ELSE 'At Risk'
        END AS Customer_Cluster
    FROM RFM_Scores
)

SELECT
    *,
    CASE
        WHEN Customer_Cluster = 'High Value' THEN 1
        WHEN Customer_Cluster = 'Medium Value' THEN 2
        WHEN Customer_Cluster = 'Low Value' THEN 3
        WHEN Customer_Cluster = 'At Risk' THEN 4
    END AS Cluster_Rank
FROM Simple_Cluster
ORDER BY Cluster_Rank, CustomerID;


/*==================================================
  STEP 3: Specialized Customer Segmentation
==================================================*/

;WITH RFM_Scores AS
(
    SELECT
        soh.CustomerID,

        DATEDIFF(
            DAY,
            MAX(soh.OrderDate),
            '20140630'
        ) AS Recency,

        COUNT(DISTINCT soh.SalesOrderID) AS Frequency,

        SUM(sod.LineTotal) AS Monetary,

        6 - NTILE(5) OVER (
            ORDER BY DATEDIFF(
                DAY,
                MAX(soh.OrderDate),
                '20140630'
            ) ASC
        ) AS R_Score,

        6 - NTILE(5) OVER (
            ORDER BY COUNT(DISTINCT soh.SalesOrderID) DESC
        ) AS F_Score,

        6 - NTILE(5) OVER (
            ORDER BY SUM(sod.LineTotal) DESC
        ) AS M_Score

    FROM Sales.SalesOrderHeader AS soh

    INNER JOIN Sales.SalesOrderDetail AS sod
        ON soh.SalesOrderID = sod.SalesOrderID

    GROUP BY soh.CustomerID
),

Specialized_Cluster AS
(
    SELECT
        *,
        CASE
            WHEN R_Score >= 4
             AND F_Score >= 4
             AND M_Score >= 4
                THEN 'High Value'

            WHEN R_Score >= 4
             AND F_Score <= 2
             AND M_Score >= 4
                THEN 'Premium One-Time Buyer'

            WHEN R_Score >= 4
             AND F_Score >= 4
             AND M_Score <= 2
                THEN 'Loyal Low Spender'

            WHEN R_Score <= 2
             AND F_Score >= 4
             AND M_Score >= 4
                THEN 'Frequent Big Spender (but Inactive)'

            WHEN R_Score = 3
             AND F_Score = 3
             AND M_Score = 3
                THEN 'Moderate Value'

            WHEN R_Score <= 2
             AND F_Score <= 2
             AND M_Score <= 2
                THEN 'Low Value'

            ELSE 'At Risk'
        END AS Customer_Cluster

    FROM RFM_Scores
)

SELECT
    *,
    CASE
        WHEN Customer_Cluster = 'High Value' THEN 1
        WHEN Customer_Cluster = 'Premium One-Time Buyer' THEN 2
        WHEN Customer_Cluster = 'Loyal Low Spender' THEN 3
        WHEN Customer_Cluster = 'Frequent Big Spender (but Inactive)' THEN 4
        WHEN Customer_Cluster = 'Moderate Value' THEN 5
        WHEN Customer_Cluster = 'Low Value' THEN 6
        WHEN Customer_Cluster = 'At Risk' THEN 7
    END AS Cluster_Rank

FROM Specialized_Cluster
ORDER BY Cluster_Rank, CustomerID;
