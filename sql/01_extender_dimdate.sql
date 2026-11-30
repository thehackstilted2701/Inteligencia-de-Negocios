-- Opcional: usar únicamente si se pretende reconstruir la clasificación.
-- UPDATE recalcula todas las fechas: revisa las reglas antes de ejecutarlo.
USE AdventureWorksDW2025;
GO

IF COL_LENGTH(N'dbo.DimDate', N'EstacionAnio') IS NULL
    ALTER TABLE dbo.DimDate ADD EstacionAnio NVARCHAR(15) NULL;
IF COL_LENGTH(N'dbo.DimDate', N'TipoSemana') IS NULL
    ALTER TABLE dbo.DimDate ADD TipoSemana NVARCHAR(20) NULL;
IF COL_LENGTH(N'dbo.DimDate', N'TipoDiaLaboral') IS NULL
    ALTER TABLE dbo.DimDate ADD TipoDiaLaboral NVARCHAR(20) NULL;
IF COL_LENGTH(N'dbo.DimDate', N'Temporada') IS NULL
    ALTER TABLE dbo.DimDate ADD Temporada NVARCHAR(20) NULL;
GO

UPDATE d
SET EstacionAnio = CASE
        WHEN MONTH(d.FullDateAlternateKey) BETWEEN 3 AND 5 THEN N'Primavera'
        WHEN MONTH(d.FullDateAlternateKey) BETWEEN 6 AND 8 THEN N'Verano'
        WHEN MONTH(d.FullDateAlternateKey) BETWEEN 9 AND 11 THEN N'Otoño'
        ELSE N'Invierno' END,
    TipoSemana = CASE
        WHEN d.EnglishDayNameOfWeek IN (N'Saturday', N'Sunday') THEN N'Fin de semana'
        ELSE N'Entre semana' END,
    TipoDiaLaboral = CASE
        WHEN d.EnglishDayNameOfWeek IN (N'Saturday', N'Sunday') THEN N'Dia de descanso'
        ELSE N'Dia habil' END,
    Temporada = CASE
        WHEN MONTH(d.FullDateAlternateKey) IN (7, 8, 12) THEN N'Vacacional'
        ELSE N'Laboral' END
FROM dbo.DimDate AS d;
GO

SELECT COUNT(*) AS TotalFechas,
       SUM(CASE WHEN EstacionAnio IS NULL OR TipoSemana IS NULL
                 OR TipoDiaLaboral IS NULL OR Temporada IS NULL
           THEN 1 ELSE 0 END) AS FilasIncompletas
FROM dbo.DimDate;
GO
