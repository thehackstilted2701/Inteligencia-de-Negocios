SELECT
    pc.EnglishProductCategoryName AS Categoria,
    CAST(SUM(f.SalesAmount) AS DECIMAL(19, 2)) AS Ventas
FROM dbo.FactInternetSales AS f
INNER JOIN dbo.DimProduct AS p ON f.ProductKey = p.ProductKey
INNER JOIN dbo.DimProductSubcategory AS ps ON p.ProductSubcategoryKey = ps.ProductSubcategoryKey
INNER JOIN dbo.DimProductCategory AS pc ON ps.ProductCategoryKey = pc.ProductCategoryKey
GROUP BY pc.EnglishProductCategoryName
ORDER BY Ventas DESC;
