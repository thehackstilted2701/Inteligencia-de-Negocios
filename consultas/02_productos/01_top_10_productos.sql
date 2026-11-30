SELECT TOP (10)
    p.EnglishProductName AS Producto,
    SUM(f.OrderQuantity) AS UnidadesVendidas,
    CAST(SUM(f.SalesAmount) AS DECIMAL(19, 2)) AS Ventas
FROM dbo.FactInternetSales AS f
INNER JOIN dbo.DimProduct AS p ON f.ProductKey = p.ProductKey
GROUP BY p.EnglishProductName
ORDER BY Ventas DESC, Producto;
