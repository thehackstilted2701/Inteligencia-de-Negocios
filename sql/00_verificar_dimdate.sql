USE AdventureWorksDW2025;
GO

SELECT
    c.name AS Columna,
    TYPE_NAME(c.user_type_id) AS Tipo,
    c.max_length AS LongitudBytes
FROM sys.columns AS c
WHERE c.object_id = OBJECT_ID(N'dbo.DimDate')
  AND c.name IN (N'EstacionAnio', N'TipoSemana', N'TipoDiaLaboral', N'Temporada')
ORDER BY c.name;

-- Comprobar las clasificaciones existentes, si las cuatro columnas están presentes.
IF COL_LENGTH(N'dbo.DimDate', N'EstacionAnio') IS NOT NULL
   AND COL_LENGTH(N'dbo.DimDate', N'TipoSemana') IS NOT NULL
   AND COL_LENGTH(N'dbo.DimDate', N'TipoDiaLaboral') IS NOT NULL
   AND COL_LENGTH(N'dbo.DimDate', N'Temporada') IS NOT NULL
BEGIN
    EXEC(N'SELECT COUNT(*) AS TotalFechas,
             SUM(CASE WHEN EstacionAnio IS NULL OR TipoSemana IS NULL
                        OR TipoDiaLaboral IS NULL OR Temporada IS NULL
                      THEN 1 ELSE 0 END) AS FilasIncompletas
           FROM dbo.DimDate;');
END;
GO
