SELECT
    CASE
        WHEN c.Gender = N'M' THEN N'Masculino'
        WHEN c.Gender = N'F' THEN N'Femenino'
        ELSE N'No indicado'
    END AS Genero,
    CAST(SUM(f.SalesAmount) AS DECIMAL(19, 2)) AS Ventas
FROM dbo.FactInternetSales AS f
INNER JOIN dbo.DimCustomer AS c ON f.CustomerKey = c.CustomerKey
GROUP BY CASE
    WHEN c.Gender = N'M' THEN N'Masculino'
    WHEN c.Gender = N'F' THEN N'Femenino'
    ELSE N'No indicado' END
ORDER BY Ventas DESC;
