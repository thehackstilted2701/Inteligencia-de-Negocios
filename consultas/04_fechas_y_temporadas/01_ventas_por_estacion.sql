SELECT
    d.EstacionAnio AS Estacion,
    CAST(SUM(f.SalesAmount) AS DECIMAL(19, 2)) AS Ventas
FROM dbo.FactInternetSales AS f
INNER JOIN dbo.DimDate AS d ON f.OrderDateKey = d.DateKey
GROUP BY d.EstacionAnio
ORDER BY Ventas DESC;
