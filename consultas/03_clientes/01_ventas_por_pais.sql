SELECT
    COALESCE(g.EnglishCountryRegionName, N'Sin país') AS Pais,
    CAST(SUM(f.SalesAmount) AS DECIMAL(19, 2)) AS Ventas
FROM dbo.FactInternetSales AS f
INNER JOIN dbo.DimCustomer AS c ON f.CustomerKey = c.CustomerKey
LEFT JOIN dbo.DimGeography AS g ON c.GeographyKey = g.GeographyKey
GROUP BY COALESCE(g.EnglishCountryRegionName, N'Sin país')
ORDER BY Ventas DESC;
