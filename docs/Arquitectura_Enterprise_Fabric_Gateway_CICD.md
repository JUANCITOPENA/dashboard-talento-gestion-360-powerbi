# Arquitectura Enterprise: SQL Server, Power BI Service, Microsoft Fabric y CI/CD con GitHub

## 1. Diseño Relacional y Transaccionalidad ACID (SQL Server)
* **Integridad y Atomicidad:** El script `DW_Talento_RRHH_SQLServer_2020_2026.sql` ejecuta la creación y carga masiva dentro de un bloque `BEGIN TRY ... BEGIN TRANSACTION ... COMMIT / ROLLBACK` con `SET XACT_ABORT ON`. Si falla una sola fila o restricción, la base de datos revierte todo el lote sin dejar registros huérfanos.
* **Normalización en Dimensiones + Esquema Estrella:** Las entidades maestras (`Dim_Empleados`, `Dim_Departamentos`, `Dim_Sucursales`, `Dim_Cargos`, `Dim_Tiempo`) están normalizadas con llaves primarias (`PK`), llaves foráneas (`FK`), restricciones `CHECK` (género, rangos de edad, calificaciones entre `1.00` y `5.00`) e índices `NONCLUSTERED INCLUDE` optimizados para consultas analíticas.
* **Retratos Dinámicos Coherentes:** La columna `FotoURL` apunta a `https://randomuser.me/api/portraits/men/{id}.jpg` o `women/{id}.jpg` respetando el género asignado y el rango de edad por nivel de cargo. En Power BI Desktop, marca la columna `FotoURL` con la **Categoría de datos: Dirección URL de la imagen**.

---

## 2. Integración con Power BI Service, On-Premises Data Gateway y Microsoft Fabric
1. **Conexión Híbrida / Gateway:** Si `DW_Talento_RRHH` reside en un servidor SQL Server local (*On-Premises*), instala el **On-Premises Data Gateway (modo estándar)**, registra el origen de datos con credenciales Windows o SQL y programa actualizaciones incrementales en Power BI Service (hasta 8 veces diarias en licencia Pro o 48 en Premium/Fabric).
2. **Arquitectura Medallion en Microsoft Fabric:**
   * **Bronze (Ingesta):** Usa *Dataflows Gen2* o *Copy Activity* de Data Factory para replicar las tablas de SQL Server hacia un **Lakehouse** en OneLake en formato Delta Parquet.
   * **Silver (Limpieza y K-Means):** Ejecuta un *Notebook* de PySpark en Fabric para recalcular periódicamente los clústeres K-Means (`Riesgo de Fuga`, `Estrellas Recientes`, `Estancados`, `En Desarrollo`) y guardar la tabla curada.
   * **Gold (Modelo Semántico Direct Lake):** Expón las tablas estrella desde el *SQL Analytics Endpoint* del Lakehouse usando el modo **Direct Lake**, logrando velocidad de memoria sin duplicar importaciones.

---

## 3. Control de Versiones y CI/CD con Power BI Projects (`.pbip`) y GitHub
1. **Formato Power BI Project (`.pbip`):** Guarda el informe en Power BI Desktop como **Proyecto de Power BI (`.pbip`)**. Esto descompone el archivo binario `.pbix` en carpetas legibles por Git:
   * `*.SemanticModel/definition/` (archivos `.tmdl` con tablas, relaciones y medidas DAX).
   * `*.Report/` (archivos JSON con las 6 páginas, posiciones y visuales).
2. **Flujo GitFlow y GitHub Actions:**
   * Crea ramas `feature/nueva-pagina`, `dev`, `qa` y `main` en GitHub.
   * Conecta el área de trabajo de desarrollo en Power BI Service / Fabric mediante **Git Integration** hacia la rama `dev`.
   * Utiliza **Deployment Pipelines** (Desarrollo -> Pruebas -> Producción) o un workflow de **GitHub Actions** con las APIs REST de Fabric para promover cambios automáticamente tras aprobar un *Pull Request*.
