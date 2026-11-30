# Inteligencia de Negocios — AdventureWorksDW

Dashboard de análisis de ventas construido con **Metabase** y **Microsoft SQL Server**, a partir de la base de datos `AdventureWorksDW2025`.

## Contenido

El dashboard se organizó en cuatro pestañas, con 12 visualizaciones:

| Pestaña | Visualizaciones |
| --- | --- |
| Resumen general | Ventas totales, pedidos, clientes, evolución mensual |
| Productos | Productos más vendidos, ventas por categoría |
| Clientes | Ventas por país, ventas por género |
| Fechas y temporadas | Ventas por estación, tipo de semana, tipo de día, temporada |

Las consultas de cada visualización se encuentran en `consultas/`, organizadas por pestaña. Se basan en `dbo.FactInternetSales` y las dimensiones correspondientes.

## Base de datos

Se necesita la **versión Data Warehouse** de AdventureWorks, restaurada en SQL Server con el nombre `AdventureWorksDW2025`.

La dimensión `dbo.DimDate` se amplió con cuatro columnas:

- `EstacionAnio`
- `TipoSemana`
- `TipoDiaLaboral`
- `Temporada`

`sql/00_verificar_dimdate.sql` consulta sin modificar la base de datos si las columnas existen y su grado de cobertura.

`sql/01_extender_dimdate.sql` **es una reconstrucción orientativa** para crear o recalcular esas categorías. **No lo ejecutes sobre tu base ya configurada sin comparar primero las reglas**, pues sobrescribe la clasificación de fechas. Las convenciones de feriados y vacaciones pueden variar según el calendario de la organización; este script usa fines de semana y temporadas ilustrativas, no un calendario oficial completo.

## Consultas y visualizaciones

En Metabase:

1. Conectar SQL Server a la base `AdventureWorksDW2025` (sin guardar credenciales en este repositorio).
2. Crear una pregunta nueva de tipo **Consulta SQL** y pegar el contenido del archivo correspondiente de `consultas/`.
3. Elegir una visualización adecuada (número, línea, barras o pastel) y guardarla en la pestaña correspondiente.
4. Si ya tienes el dashboard funcionando, **no es necesario crearlo de nuevo**: los SQL de este repositorio permiten documentar y reproducir las métricas.

Las consultas son de solo lectura. La tabla `FactInternetSales` contiene **renglones** de pedidos; por eso el número de pedidos se calcula con `COUNT(DISTINCT SalesOrderNumber)` y el número de clientes con `COUNT(DISTINCT CustomerKey)`.

## Requisitos

- SQL Server con `AdventureWorksDW2025`.
- Metabase conectado a SQL Server.
- Permisos de consulta sobre las tablas del esquema `dbo`.
- Permisos de modificación de `dbo.DimDate` **solo** en caso de ejecutar el script opcional de extensión.

## Alcance y procedencia de los scripts

Este paquete **reconstruye las consultas a partir de la estructura y métricas documentadas del dashboard**; no es una exportación literal de las preguntas guardadas en la instancia local de Metabase. Las consultas deben contrastarse con las preguntas originales si se necesita equivalencia exacta de filtros, métricas y resultados.

No se incluye una copia de la base de datos, credenciales, respaldos de Metabase ni imágenes que no estén disponibles. Las capturas del dashboard deben obtenerse desde la instalación local antes de presentar el repositorio como evidencia visual.

Documentación del esquema de ejemplo: https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/adventure-works/data-warehouse-install-script
