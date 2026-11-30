SELECT CAST(COALESCE(SUM(f.SalesAmount), 0) AS DECIMAL(19, 2)) AS VentasTotales
FROM dbo.FactInternetSales AS f;
