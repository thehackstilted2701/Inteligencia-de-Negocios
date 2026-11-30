SELECT
    CONVERT(CHAR(7), d.FullDateAlternateKey, 120) AS Mes,
    CAST(SUM(f.SalesAmount) AS DECIMAL(19, 2)) AS Ventas
FROM dbo.FactInternetSales AS f
INNER JOIN dbo.DimDate AS d ON f.OrderDateKey = d.DateKey
GROUP BY CONVERT(CHAR(7), d.FullDateAlternateKey, 120)
ORDER BY Mes;
