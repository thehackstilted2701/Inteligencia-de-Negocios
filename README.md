# Inteligencia de Negocios — AdventureWorksDW

Dashboard de análisis de ventas construido con Metabase y Microsoft SQL Server, a partir de la base de datos `AdventureWorksDW2025`.

## Contenido

El dashboard se organizó en cuatro pestañas, con 12 visualizaciones:

| Pestaña | Visualizaciones |
|---|---|
| Resumen general | Ventas totales, pedidos, clientes, evolución mensual |
| Productos | Productos más vendidos, ventas por categoría |
| Clientes | Ventas por país, ventas por género |
| Fechas y temporadas | Ventas por estación, tipo de semana, tipo de día, temporada |

Las consultas de cada visualización se encuentran en `consultas/`, organizadas por pestaña. Se basan en `dbo.FactInternetSales` y las dimensiones correspondientes.

## Base de datos

El proyecto utiliza la base de datos `AdventureWorksDW2025`, correspondiente a la versión Data Warehouse de AdventureWorks, ejecutada en Microsoft SQL Server.

### Instalación y configuración de la base de datos

El repositorio incluye el archivo comprimido `sql/AdventureWorksDW2025_Completo.zip`, que contiene un script SQL con la estructura y los datos de la base de datos.

Para preparar la base de datos en otra computadora, se deben seguir estos pasos:

1. Descargar el repositorio desde GitHub.
2. Localizar el archivo `AdventureWorksDW2025_Completo.zip` dentro de la carpeta `sql/`.
3. Extraer el archivo `AdventureWorksDW2025_Completo.sql`.
4. Abrir Microsoft SQL Server Management Studio (SSMS).
5. Abrir el archivo SQL extraído.
6. Ejecutar el script para crear la base de datos e insertar sus registros.
7. Esperar a que finalice la ejecución antes de realizar consultas.

**Consideraciones:**

- El script fue generado para SQL Server 2025.
- Se requieren permisos para crear bases de datos y sus objetos.
- Se recomienda contar con suficiente espacio de almacenamiento, ya que el script incluye los registros de las tablas.
- La base de datos `AdventureWorksDW2025` no debe existir previamente en la instancia de destino, debido a que el script contiene instrucciones para crearla.
- No se debe ejecutar sobre la base de datos original del proyecto, ya que esta ya se encuentra instalada.

### Modificaciones de DimDate

La dimensión `dbo.DimDate` se amplió con cuatro columnas:

- `EstacionAnio`
- `TipoSemana`
- `TipoDiaLaboral`
- `Temporada`

El archivo `sql/00_verificar_dimdate.sql` consulta sin modificar la base de datos si las columnas existen y su grado de cobertura.

El archivo `sql/01_extender_dimdate.sql` es una reconstrucción orientativa para crear o recalcular esas categorías. No debe ejecutarse sobre una base ya configurada sin comparar primero las reglas, pues sobrescribe la clasificación de fechas. Las convenciones de feriados y vacaciones pueden variar según el calendario de la organización; este script utiliza fines de semana y temporadas ilustrativas, no un calendario oficial completo.

## Consultas y visualizaciones

En Metabase:

1. Conectar SQL Server a la base `AdventureWorksDW2025`, sin guardar credenciales en este repositorio.
2. Crear una pregunta nueva de tipo Consulta SQL y pegar el contenido del archivo correspondiente de `consultas/`.
3. Elegir una visualización adecuada (número, línea, barras o pastel) y guardarla en la pestaña correspondiente.
4. Si ya se tiene el dashboard funcionando, no es necesario crearlo de nuevo: los SQL de este repositorio permiten documentar y reproducir las métricas.

Las consultas son de solo lectura. La tabla `FactInternetSales` contiene renglones de pedidos; por eso el número de pedidos se calcula con `COUNT(DISTINCT SalesOrderNumber)` y el número de clientes con `COUNT(DISTINCT CustomerKey)`.

## Requisitos

- Microsoft SQL Server 2025 (versión utilizada para generar el script).
- Microsoft SQL Server Management Studio (SSMS).
- Metabase conectado a SQL Server.
- Permisos de consulta sobre las tablas del esquema `dbo`.
- Permisos de modificación de `dbo.DimDate` solo en caso de ejecutar el script opcional de extensión.

## Alcance y procedencia de los scripts

Este proyecto incluye:

- Un script SQL completo de estructura y datos de `AdventureWorksDW2025`, distribuido en formato ZIP dentro de `sql/`.
- Scripts de verificación y extensión de la dimensión `DimDate`.
- Doce consultas SQL utilizadas para documentar las métricas del dashboard.

Las consultas fueron reconstruidas a partir de la estructura y las métricas documentadas del dashboard; no son una exportación literal de las preguntas guardadas en la instancia local de Metabase. Deben contrastarse con las preguntas originales si se necesita equivalencia exacta de filtros, métricas y resultados.

No se incluyen credenciales, respaldos de Metabase ni imágenes que no estén disponibles. Las capturas del dashboard deben obtenerse desde la instalación local antes de presentar el repositorio como evidencia visual.

Documentación del esquema de ejemplo: https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/adventure-works/data-warehouse-install-script