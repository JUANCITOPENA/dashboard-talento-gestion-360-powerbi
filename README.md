<div align="center">

![Portada Dashboard RRHH 360° & Tooltips Dinámicos](assets/portada_dashboard_rrhh_360.jpg)

# 📊 TALENTO & GESTIÓN 360° — LIBRO Y MANUAL COMPLETO DE INTELIGENCIA DE NEGOCIOS (BI)
### Plataforma Analítica End-to-End de RRHH, Desempeño 9-Box, Nómina, Retención K-Means, Incidencias MT y Horarios & Ponches (2020–2026)

![Power BI](https://img.shields.io/badge/Power%20BI-PBIP%20%7C%20PBIR%20%7C%20TMDL-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![SQL Server](https://img.shields.io/badge/SQL%20Server-ACID%20%26%20T--SQL-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![DAX](https://img.shields.io/badge/DAX-132%20Medidas%20%2B%20HTML%2FSVG-0D9488?style=for-the-badge)
![RLS](https://img.shields.io/badge/Seguridad-4%20Roles%20RLS%20Din%C3%A1micos-1E3A8A?style=for-the-badge)
![GitHub Actions](https://img.shields.io/badge/CI%2FCD-GitHub%20Actions%20%26%20Fabric-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)

> **Manual Técnico y de Negocio Paso a Paso (Desde Cero hasta Producción)**  
> Cada página, cada gráfico, cada uno de los **21 tooltips HTML/SVG**, cada bloque de **medidas DAX**, el **Data Warehouse ACID (0 incongruencias)**, los **4 roles RLS** y las **decisiones gerenciales** explicadas en detalle para **República Dominicana (`RD$` y Ley 139-97)**.

</div>

---

## 📑 Índice Maestro del Libro
1. [Introducción, Tipo de Proyecto y Visión de Negocio](#-1-introducción-tipo-de-proyecto-y-visión-de-negocio)
2. [Problemas de Negocio, Soluciones e Impacto Real](#-2-problemas-de-negocio-soluciones-e-impacto-real)
3. [Stack Tecnológico, Metodología y Arquitectura](#-3-stack-tecnológico-metodología-y-arquitectura)
4. [Data Warehouse y Set de Datos Auditado (10 Tablas • 0 Incongruencias)](#-4-data-warehouse-y-set-de-datos-auditado-10-tablas--0-incongruencias)
5. [Guía Paso a Paso: Cómo Construir Todo Desde Cero](#-5-guía-paso-a-paso-cómo-construir-todo-desde-cero)
6. [Catálogo Completo de Medidas DAX, KPIs y HTML/SVG (Cómo Crearlas y Dónde Van)](#-6-catálogo-completo-de-medidas-dax-kpis-y-htmlsvg)
7. [Manual Detallado de las 9 Páginas del Dashboard (Datos, Decisiones y Configuración)](#-7-manual-detallado-de-las-9-páginas-del-dashboard)
8. [Manual Individual de los 21 Tooltips HTML/SVG (Visual Afectado, Lógica y Captura)](#-8-manual-individual-de-los-21-tooltips-htmlsvg)
9. [40 Preguntas de Negocio BI (Word y PDF)](#-9-40-preguntas-de-negocio-bi-word-y-pdf)
10. [Autor y Contacto Oficial](#-10-autor-y-contacto-oficial)

---

## 🧭 1. Introducción, Tipo de Proyecto y Visión de Negocio

**Talento & Gestión 360°** es una solución **Enterprise Business Intelligence (BI) End-to-End** diseñada para unificar toda la operación de Capital Humano de una corporación multi-sucursal en República Dominicana durante el período **2020–2026**.

- **Tipo de Proyecto:** Plataforma BI Corporativa End-to-End (Data Warehouse SQL Server ACID + Excel sincronizado + Modelo Tabular TMDL + Reporte PBIR Modular + Seguridad RLS + Documentación Ejecutiva).
- **Audiencia:** Dirección General (CEO/CFO), Dirección de Gestión Humana (CHRO), Gerentes de Sucursal, Gerentes de Departamento, Legal/Cumplimiento y Operaciones.
- **Cifras Maestras Verificadas (Dataset Limpio):**
  - **2,000** colaboradores históricos (**1,456** vigentes: **1,196** activos + **260** en vacaciones/licencias; **544** bajas).
  - **72.8%** Retención global • **27.2%** Rotación acumulada • **98.2%** Asistencia real (Ley 139-97).
  - **3.89 / 5.0** Desempeño promedio • **74.1%** Cumplimiento OKR • **84.6%** Clima Laboral.
  - **31,159** registros de nómina • **4,403** evaluaciones K-Means • **3,165** eventos de historial • **2,636** incidencias laborales • **19,206** ponches biométricos 2026.

---

## 🎯 2. Problemas de Negocio, Soluciones e Impacto Real

| 🚨 Problema de Negocio | ✅ Solución Implementada | 📈 Impacto Directo en el Negocio |
| :--- | :--- | :--- |
| **Información aislada** en hojas de nómina, evaluaciones, ponches e incidencias legales. | **Data Warehouse Estrella (5 Dim + 5 Fact)** con llaves primarias/foráneas y transacciones ACID. | **100% fuente única de verdad**; elimina reconciliaciones manuales semanales. |
| **Fuga silenciosa de talento clave** subpagado o con >24 meses sin ascenso. | **Modelo K-Means en 4 cuadrantes** + KPI `[Riesgo Critico Subpagados]` + `[ROI Retencion Estimado]`. | Permite intervenciones salariales focalizadas antes de perder talento estratégico. |
| **Ausentismo distorsionado** por no descontar feriados oficiales de RD. | `Dim_Tiempo` con **feriados oficiales RD (Ley 139-97)** y medidas exactas de días laborables. | Medición real de asistencia (**98.2%**) y puntualidad por turno y sucursal. |
| **Gráficos estáticos sin contexto individual** al explorar tendencias. | **21 Tooltips HTML/SVG de gran formato** (`760×560`, `940×660`, `980×680`) con fotos HD, gauges y `TOPN` dinámico. | El ejecutivo obtiene el "quién, cuánto y por qué" sin salir del gráfico actual. |
| **Riesgo de exposición salarial** entre gerentes y empleados. | **4 Roles RLS dinámicos** (`USERPRINCIPALNAME()`) en TMDL + tabla puente SQL Server. | Gobernanza y confidencialidad total por sucursal, departamento o autoservicio. |

---

## 🛠️ 3. Stack Tecnológico, Metodología y Arquitectura

- **Almacenamiento & ETL:** SQL Server (`DW_Talento_RRHH`, T-SQL ACID con `SET XACT_ABORT ON`, `TRY...CATCH`, `CHECK`, índices `NONCLUSTERED INCLUDE`) + Excel Multi-Hoja (`data/DW_Talento_RRHH_2020_2026.xlsx`).
- **Modelado & Reporteo:** Power BI Desktop en formato **PBIP + SemanticModel (TMDL) + Report (PBIR)**.
- **Lenguajes:** **DAX** (132 medidas), **Power Query (M)** (`Dim_Tiempo_Feriados_RD_2020_2026.pq`), **HTML5 / CSS3 / SVG** (`HTML Content`), **T-SQL** y **Python** (auditoría de calidad de datos).
- **Metodología:** **Kimball (Esquema Estrella)** + **Storytelling con Datos (regla 60-30-10 WCAG AAA)** + **GitOps / CI/CD** (`docs/ci-cd-powerbi.yml`).

```text
SQL Server (ACID) / Excel (.xlsx) ──▶ Power Query (M) ──▶ Modelo Estrella TMDL (10 Tablas + 132 DAX + 4 RLS)
                                                                      │
                                                                      ▼
                                            Reporte PBIR (9 Páginas 16:9 + 21 Tooltips HTML/SVG)
```

---

## 🗄️ 4. Data Warehouse y Set de Datos Auditado (10 Tablas • 0 Incongruencias)

Reglas de calidad aplicadas sobre el 100% del dataset:
- **0 registros** en tablas de hechos con `FechaKey < FechaIngreso` o `FechaKey > FechaBaja`.
- **0 cargos operativos** (*Auxiliar, Operador, Almacén, Seguridad, Despacho*) en modalidad `Remoto`.
- **100% de cobertura** en `Fact_Asistencia_Horarios` para todos los empleados vigentes.
- **Vacaciones Programadas** normalizadas en estatus `Resuelto` (cero registros erróneos en investigación).

| # | Tabla | Tipo | Filas | Llave / Relaciones |
| :-: | :--- | :---: | :---: | :--- |
| 1 | **`Dim_Empleados`** | Dimensión | **2,000** | PK `EmpleadoSK` • FK `DepartamentoID`, `SucursalID`, `CargoID` |
| 2 | **`Dim_Departamentos`** | Dimensión | **20** | PK `DepartamentoID` → `Dim_Empleados` |
| 3 | **`Dim_Sucursales`** | Dimensión | **12** | PK `SucursalID` → `Dim_Empleados` (4 Gran Santo Domingo + 8 regionales) |
| 4 | **`Dim_Cargos`** | Dimensión | **11** | PK `CargoID` → `Dim_Empleados` (ordenado por `OrdenNivel`) |
| 5 | **`Dim_Tiempo`** | Dimensión | **2,557** | PK `FechaKey` → 4 tablas de hechos (Feriados RD Ley 139-97) |
| 6 | **`Fact_Nomina_Asistencia`** | Hechos | **31,159** | PK `NominaSK` • FK `FechaKey`, `EmpleadoSK` |
| 7 | **`Fact_Evaluaciones_KMeans`** | Hechos | **4,403** | PK `EvaluacionSK` • FK `FechaKey`, `EmpleadoSK` |
| 8 | **`Fact_Historial_Empleado`** | Hechos | **3,165** | PK `HistorialSK` • FK `EmpleadoSK` |
| 9 | **`Fact_Incidencias_Laborales`** | Hechos | **2,636** | PK `IncidenciaSK` • FK `FechaKey`, `EmpleadoSK` |
| 10 | **`Fact_Asistencia_Horarios`** | Hechos | **19,206** | PK `AsistenciaSK` • FK `FechaKey`, `EmpleadoSK` |

---

## 🛠️ 5. Guía Paso a Paso: Cómo Construir Todo Desde Cero

1. **Despliegue de Datos (SQL Server o Excel):**
   - Ejecuta `sql/DW_Talento_RRHH_SQLServer_2020_2026.sql` y `sql/Fact_Asistencia_Horarios_SQLServer.sql` en SSMS (o conecta Power BI a `data/DW_Talento_RRHH_2020_2026.xlsx` vía el parámetro `OrigenExcel` en `expressions.tmdl`).
2. **Relaciones del Modelo Estrella (`relationships.tmdl`):**
   - Todas `1:*` dirección única (`Dim → Fact`) pasando por `Dim_Empleados` para evitar rutas ambiguas con `Dim_Sucursales` y `Dim_Departamentos`.
   - Marca `Dim_Tiempo` como **Tabla de fechas**, ordena `MesNombre` por `MesNum` y `NivelJerarquico` por `OrdenNivel`, y asigna categoría **Dirección URL de imagen** a `Dim_Empleados[FotoURL]`.
3. **Importar Visual `HTML Content`:**
   - Desde AppSource (ya auto-registrado en `report.json` como `htmlContent443BE3AD55E043BF878BED274D3A6855` con `legacyRendering: true`).
4. **Configurar Seguridad RLS (`definition/roles/`):**
   - `RLS_Corporativo_Global`, `RLS_Gerente_Sucursal`, `RLS_Gerente_Departamento` y `RLS_Autoservicio_Empleado` (`USERPRINCIPALNAME()`).

---

## 📐 6. Catálogo Completo de Medidas DAX, KPIs y HTML/SVG

El modelo contiene **132 medidas DAX** en `_Medidas_DAX.tmdl`. Aquí tienes cada bloque explicado (qué mide, su fórmula y en qué visual se coloca):

### A. Headcount, Rotación y Asistencia (`01. Headcount y Rotación`)
| Medida DAX | Fórmula / Lógica | Dónde se usa en el Dashboard |
| :--- | :--- | :--- |
| **`Empleados Activos`** | `COALESCE(CALCULATE(DISTINCTCOUNT(Dim_Empleados[EmpleadoSK]), Dim_Empleados[Estatus] = "Activo"), 0)` | KPI Pág. 1, Combinado Headcount, `tt_01`, `tt_02`, `tt_03`, `tt_14`. |
| **`Total Bajas`** | `COALESCE(CALCULATE(DISTINCTCOUNT(Dim_Empleados[EmpleadoSK]), NOT(ISBLANK(Dim_Empleados[FechaBaja]))), 0)` | KPI Pág. 1 y Pág. 3, Rotación Mensual, `tt_05`, `tt_12`. |
| **`Bajas Voluntarias` / `Involuntarias`** | `CALCULATE([Total Bajas], Dim_Empleados[TipoBaja] = "Voluntaria" / "Involuntaria")` | Barras agrupadas Pág. 3 y barras comparativas en `tt_05_rotacion_mes`. |
| **`Indice Rotacion %`** | `COALESCE(DIVIDE([Total Bajas], COUNTROWS(Dim_Empleados), 0), 0)` | KPI Pág. 1 y Pág. 3, Línea de tendencia y Gauge en `tt_05`. |
| **`Tasa Retencion %`** | `1 - [Indice Rotacion %]` | KPI Pág. 1, barras de retención en `tt_01` y `tt_05`. |
| **`Tasa Ausentismo %`** | `COALESCE(DIVIDE(SUM(Fact_Nomina_Asistencia[DiasAusencia]), SUM(Fact_Nomina_Asistencia[DiasLaborables]), 0), 0)` | Columnas de `Evolución Mensual de Asistencia y Ausentismo %` (Pág. 3) y `tt_06`. |
| **`Puntualidad Asistencia %`** | `1 - [Tasa Ausentismo %]` | Línea eje Y2 en Pág. 3 y Donut SVG en `tt_06_asistencia`. |

### B. Evaluación, 9-Box, OKR y Clima (`02. Evaluación y Clima`)
| Medida DAX | Fórmula / Lógica | Dónde se usa en el Dashboard |
| :--- | :--- | :--- |
| **`Desempeno Promedio`** | `COALESCE(AVERAGE(Fact_Evaluaciones_KMeans[PuntajeDesempeno]), 0)` | KPI Pág. 2, Eje X Matriz 9-Box, `tt_01`, `tt_02`, `tt_07`, `tt_11`, `tt_16..18`. |
| **`Cumplimiento OKR %`** | `COALESCE(AVERAGE(Fact_Evaluaciones_KMeans[CumplimientoOKR]) / 100, 0)` | KPI Pág. 2, Barras OKR, Donut SVG en `tt_01`/`tt_13`, `tt_04`, `tt_11`, `tt_18`. |
| **`Indice Clima Laboral %`** | `COALESCE(AVERAGE(Fact_Evaluaciones_KMeans[IndiceClima]) / 100, 0)` | KPI Pág. 3, Donut SVG en `tt_03`, barras en `tt_05`. |
| **`Score eNPS`** | `COALESCE(AVERAGE(Fact_Evaluaciones_KMeans[ScoreENPS]), 0)` | KPI Pág. 3 y tarjeta KPI en `tt_05_rotacion_mes`. |
| **`Comp Liderazgo` / `Ejecucion` / `Innovacion`** | `COALESCE(AVERAGE(Fact_Evaluaciones_KMeans[Comp...]), 0)` | Visual Competencias Pág. 2 y gráfico de 4 columnas en `tt_07` y `tt_11`. |
| **`Talento Alto Potencial`** | Conteo de colaboradores con `PuntajeDesempeno >= 4.0 && PuntajePotencial >= 4.0` | KPI Pág. 2 y tarjeta en `tt_04_okr_comp`. |

### C. Nómina, Compensación y Beneficios (`03. Nómina y Compensación`)
| Medida DAX | Fórmula / Lógica | Dónde se usa en el Dashboard |
| :--- | :--- | :--- |
| **`Masa Salarial RD$`** | `"RD$ " & FORMAT(COALESCE([Masa Salarial Mensual], 0), "#,##0")` | KPI Pág. 4, Combinado Nómina vs. Presupuesto, `tt_07`, `tt_14`. |
| **`Salario Promedio RD$`** | `"RD$ " & FORMAT(COALESCE(AVERAGE(Dim_Empleados[SalarioBaseMensual]), 0), "#,##0")` | KPI Pág. 4, `tt_01`, `tt_03`, `tt_07`, `tt_08`, `tt_13`, `tt_16..18`. |
| **`Banda Mercado Promedio`** | `COALESCE(AVERAGE(Dim_Empleados[BandaMercadoRef]), 0)` | Barras Salario vs. Banda (Pág. 4), `tt_03`, `tt_08`, `tt_13`. |
| **`Ejecucion Presupuestaria %`** | `COALESCE(DIVIDE([Masa Salarial Mensual], [Presupuesto Total], 0), 0)` | KPI Pág. 4 y badge superior en `tt_07_nomina_presup`. |
| **`Costo Horas Extras RD$`** | `"RD$ " & FORMAT(COALESCE(SUM(Fact_Nomina_Asistencia[HorasExtras]), 0), "#,##0")` | KPI Pág. 4 y tarjeta en `tt_07_nomina_presup`. |
| **`Inversion Beneficios RD$`** | `"RD$ " & FORMAT(COALESCE(SUM(Fact_Nomina_Asistencia[CostoBeneficios]), 0), "#,##0")` | Treemap de Beneficios (Pág. 4) y `tt_14_beneficios_treemap`. |

### D. Retención K-Means, Incidencias MT y Horarios (`04`, `07`, `08`)
| Medida DAX | Fórmula / Lógica | Dónde se usa en el Dashboard |
| :--- | :--- | :--- |
| **`Empleados Riesgo Fuga`** | Conteo de empleados en cuadrante `"Riesgo de Fuga"` | KPI Pág. 6, `tt_05`, `tt_09_brecha_acad`. |
| **`Riesgo Critico Subpagados`** | Alto desempeño + brecha salarial negativa + `>24` meses sin ascenso | KPI Pág. 6 y tarjeta en `tt_09_brecha_acad`. |
| **`Inversion Retencion RD$` / `ROI Retencion Estimado`** | Suma de `AjusteRetencionSugerido` y relación costo reemplazo vs. ajuste | KPIs Pág. 6 y `tt_09_brecha_acad`. |
| **`Total Incidencias` / `Casos Criticos y MT`** | `COUNTROWS(Fact_Incidencias_Laborales)` y filtro `Severidad IN {"Crítica","Alta"}` | KPIs Pág. 7, `tt_10_incidencias_tipo`, `tt_15_incidencias_mes`. |
| **`Dias Perdidos Incidencias` / `Costo Incidencias RD$`** | `SUM(DiasAfectados)` y `"RD$ " & FORMAT(SUM(CostoEstimadoRD), "#,##0")` | KPIs Pág. 7, `tt_06`, `tt_10`, `tt_15`. |
| **`Total Ponches` / `Total Tardanzas` / `Puntualidad Horaria %`** | `COUNTROWS(Fact_Asistencia_Horarios)`, `MinutosTardanza > 0` y `% a tiempo` | KPIs Pág. 8 y `tt_19`, `tt_20`, `tt_21`. |
| **`Minutos Tardanza Promedio` / `Horas Extras Registradas`** | `AVERAGE(MinutosTardanza)` y `SUM(HorasExtrasDia)` | Gráficos Pág. 8 y `tt_19`, `tt_20`, `tt_21`. |

### E. Cómo se Crean y Configuran las Medidas HTML Content / SVG (`05` y `09`)
1. Crea una medida DAX que devuelva una cadena HTML completa con `position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;` (cero bordes ni scroll).
2. Inserta el visual **HTML Content** en el lienzo, arrastra la medida al campo **Values / Content** y activa **`Compatibility → Legacy Rendering: On`**.
3. Desactiva **Fondo**, **Borde**, **Sombra** y **Título** del contenedor visual para integración perfecta.

---

## 🖥️ 7. Manual Detallado de las 9 Páginas del Dashboard

### 📊 Página 1: Resumen Ejecutivo (`pag_resumen`)
![Página 1 - Resumen Ejecutivo](assets/Screenshot_1.png)
- **Datos que muestra:** Plantilla activa (`1,196` activos / `1,456` vigentes), retención (`72.8%`), rotación (`27.2%`), evolución anual de headcount vs. bajas, distribución por departamento y género, y tabla HTML consolidada por sucursal con barra salarial `RD$`.
- **Importancia de negocio:** Es la portada ejecutiva para el Comité Directivo; en 10 segundos resume el tamaño, estabilidad y costo de la fuerza laboral.
- **Decisiones que se toman:** Aprobar planes de contratación por sucursal, detectar departamentos sobredimensionados o con fugas anómalas y equilibrar diversidad de género.
- **Configuración de visuales:** 5 KPI HTML arriba (`y:74`) + Gráfico Combinado (`Dim_Tiempo[Anio]` en Eje X, `[Empleados Activos]` y `[Total Bajas]` en Y) + Barras Horizontales (`Dim_Departamentos[Departamento]`) + Anillo (`Dim_Empleados[Genero]`) + Tabla HTML Sucursales.
- **Tooltips asociados:** `tt_01_headcount`, `tt_02_deptos`, `tt_03_genero`.

---

### 🎯 Página 2: Evaluación y Desempeño 9-Box (`pag_evaluacion`)
![Página 2 - Evaluación y Desempeño](assets/Screenshot_2.png)
- **Datos que muestra:** Desempeño promedio (`3.89/5.0`), cumplimiento OKR (`74.1%`), matriz **9-Box** (Desempeño vs. Potencial), cumplimiento OKR por área, competencias clave (Liderazgo, Ejecución, Innovación) y tabla Top Talento con fotos.
- **Importancia de negocio:** Mide si la inversión salarial se traduce en resultados reales y prepara el plan de sucesión gerencial.
- **Decisiones que se toman:** Seleccionar candidatos a promoción (Alto Potencial), asignar bonos por OKR y diseñar planes de capacitación para cerrar brechas de competencias.
- **Configuración de visuales:** Matriz 9-Box HTML + Barras agrupadas (`Dim_Departamentos`, `[Cumplimiento OKR %]` y `[Promedio Competencias %]`) + Radar/Barras de competencias + Tabla HTML Top Talento con scroll.
- **Tooltips asociados:** `tt_04_okr_comp`, `tt_11_competencias_p2`.

---

### 🔄 Página 3: Clima Laboral, Rotación y Asistencia (`pag_clima`)
![Página 3 - Clima y Rotación](assets/Screenshot_3.png)
- **Datos que muestra:** Clima Laboral (`84.6%`), Score eNPS (`+67.7`), rotación mensual voluntaria vs. involuntaria, encuesta de clima 100% apilada por dimensión, motivos de baja y evolución mensual de asistencia (`98.2%`) vs. ausentismo (`1.8%`) bajo **Ley 139-97**.
- **Importancia de negocio:** Conecta la satisfacción interna con la pérdida de talento y el ausentismo operativo.
- **Decisiones que se toman:** Atacar las causas raíz de renuncias voluntarias, intervenir departamentos con clima bajo y reforzar control de asistencia en meses pico.
- **Configuración de visuales:** Combinado Rotación (`Dim_Tiempo[MesNombre]`, `[Bajas Voluntarias]`, `[Bajas Involuntarias]`, `[Indice Rotacion %]`) + Barras Motivos (`Dim_Empleados[MotivoBaja]`) + Combinado Doble Eje `p3_c4` (`[Tasa Ausentismo %]` en Y, `[Puntualidad Asistencia %]` en Y2).
- **Tooltips asociados:** `tt_05_rotacion_mes`, `tt_06_asistencia`, `tt_12_motivos_baja`.

---

### 💰 Página 4: Compensación, Nómina y Beneficios (`pag_nomina`)
![Página 4 - Nómina y Compensación](assets/Screenshot_4.png)
- **Datos que muestra:** Masa salarial en `RD$`, ejecución presupuestaria, horas extras, salario promedio vs. banda de mercado por nivel jerárquico, treemap de beneficios y dispersión de equidad salarial.
- **Importancia de negocio:** Control financiero directo de la partida presupuestaria más grande de la empresa (nómina y beneficios).
- **Decisiones que se toman:** Corregir desviaciones presupuestarias, nivelar puestos críticos subpagados frente al mercado RD y optimizar el gasto en horas extras.
- **Configuración de visuales:** Combinado Apilado Nómina vs. Presupuesto + Barras Agrupadas (`Dim_Cargos[NivelJerarquico]`, `[Salario Promedio]` vs. `[Banda Mercado Promedio]`) + Treemap Beneficios + Scatter de Equidad.
- **Tooltips asociados:** `tt_07_nomina_presup`, `tt_08_banda_mercado`, `tt_13_equidad_scatter`, `tt_14_beneficios_treemap`.

---

### 👤 Página 5: Ficha 360° e Historial del Empleado (`pag_ficha`)
![Página 5 - Ficha Empleado 360](assets/Screenshot_5.png)
- **Datos que muestra:** Expediente individual completo con foto HD (`104×104`), cargo, sucursal, antigüedad, modalidad, correo, salario, evolución salarial/desempeño, historial de promociones y tabla de evaluaciones por período.
- **Importancia de negocio:** Permite a RRHH y gerentes revisar un caso individual en 1 clic durante evaluaciones 1-a-1 o comités de promoción (ej. detectar perfiles sobrecalificados como *Yudelka Tavárez Jiménez*).
- **Decisiones que se toman:** Aprobar ascensos, movilidad interna, ajustes salariales individuales o planes de mejora.
- **Configuración de visuales:** Slicer `Dim_Empleados[NombreCompleto]` + Tarjeta Ficha 360° HTML + Combinado Salario/Desempeño (`p5_c1`) + Tabla Nativa Historial (`p5_t1`) + Tabla Nativa Evaluaciones (`p5_t2`).
- **Tooltips asociados:** `tt_16_ficha_salario`, `tt_17_ficha_historial`, `tt_18_ficha_eval`.

---

### 🛡️ Página 6: Talento, Riesgo de Fuga y Retención K-Means (`pag_retencion`)
![Página 6 - Talento y Retención K-Means](assets/Screenshot_6.png)
- **Datos que muestra:** Matriz SVG K-Means en 4 cuadrantes (*Riesgo de Fuga, Estrellas Recientes, Estancados, En Desarrollo*), empleados subpagados críticos, brecha salarial por nivel académico, inversión sugerida de retención y **ROI estimado**.
- **Importancia de negocio:** Convierte la analítica descriptiva en **analítica prescriptiva**: dice exactamente a quién retener, cuánto cuesta y cuál es el retorno financiero.
- **Decisiones que se toman:** Aprobar presupuesto de retención focalizada y priorizar ascensos en perfiles con >24 meses estancados.
- **Configuración de visuales:** Matriz SVG K-Means (`HTML_Matriz_KMeans_SVG`) + Barras Brecha por Nivel Académico (`Dim_Empleados[NivelAcademico]`) + Tabla HTML Prioridad Crítica.
- **Tooltips asociados:** `tt_09_brecha_acad`.

---

### ⚖️ Página 7: Incidencias Laborales y Ministerio de Trabajo (`pag_incidencias`)
![Página 7 - Incidencias y MT](assets/Screenshot_7.png)
- **Datos que muestra:** Total de incidencias (`2,636`), días productivos perdidos, costo financiero `RD$`, casos críticos/MT, distribución por tipo/categoría y bitácora de casos con fotos.
- **Importancia de negocio:** Mitiga riesgos legales ante el Ministerio de Trabajo (MT), controla accidentes laborales y cuantifica el costo oculto de licencias y suspensiones.
- **Decisiones que se toman:** Reforzar seguridad industrial en plantas con accidentes, auditar casos legales abiertos y reducir ausencias injustificadas.
- **Configuración de visuales:** Barras por `Fact_Incidencias_Laborales[TipoIncidencia]` + Combinado Mensual Incidencias/Días + Anillo Categorías + Bitácora HTML.
- **Tooltips asociados:** `tt_10_incidencias_tipo`, `tt_15_incidencias_mes`.

---

### 🕒 Página 8: Horarios, Turnos y Ponches (`pag_asistencia`)
![Página 8 - Horarios y Ponches](assets/Screenshot_8.png)
- **Datos que muestra:** Total de ponches 2026 (`19,206`, 100% cobertura en vigentes), puntualidad horaria, tardanzas por turno, horas extras diarias y tabla detallada de control diario de ponches.
- **Importancia de negocio:** Control operativo diario de entrada/salida para plantas, almacenes y sucursales comerciales.
- **Decisiones que se toman:** Reasignar turnos problemáticos, controlar fatiga por exceso de horas extras y aplicar medidas disciplinarias objetivas por reincidencia en tardanzas.
- **Configuración de visuales:** Barras Tardanzas por `Fact_Asistencia_Horarios[Turno]` + Combinado Tardanzas/Horas Extras + Anillo `EstadoAsistencia` + Tabla HTML Control Diario.
- **Tooltips asociados:** `tt_19_turnos_top10`, `tt_20_tardanzas_hex_top10`, `tt_21_estados_asist_top10`.

---

### 👨‍💻 Página 9: Autor y Arquitectura del Proyecto (`pag_autor`)
![Página 9 - Autor](assets/Screenshot_9.png)
- **Datos que muestra:** Biografía técnica del autor (**Ing. Juancito Peña Vizcaíno**), resumen de arquitectura PBIP/TMDL/SQL Server y botones interactivos con íconos HD de redes sociales (`LinkedIn`, `GitHub`, `YouTube`, `Instagram`, `Facebook`).
- **Importancia de negocio:** Gobernanza, trazabilidad de autoría y canal directo de soporte técnico para el portafolio empresarial.

---

## 🔍 8. Manual Individual de los 21 Tooltips HTML/SVG

> **Cómo conectar cualquier tooltip en Power BI Desktop:** Selecciona el gráfico nativo → Panel **Formato** → **General** → **Información sobre herramientas (Tooltips)** → Activar → **Tipo:** `Página de informe` → **Página:** seleccionar `tt_XX_...`.

---

### 1. `tt_01_headcount` — Ficha 360° Talento Líder & Plantilla (`760×560`)
- **Visual afectado:** Combinado *Headcount vs. Bajas* (Página 1).
- **Medida DAX:** `HTML_TT_01_Headcount` — Foto `128×128 px`, Donut SVG de OKR, 3 KPIs (`Salario Promedio`, `Edad Promedio`, `Retención %`) y barras de OKR y Clima.
- **Decisión:** Ver al instante el perfil líder y la salud demográfica del año filtrado.

![tt_01_headcount](assets/1.png)

---

### 2. `tt_02_deptos` — Top 4 Talento & Desempeño del Área (`760×560`)
- **Visual afectado:** Barras *Headcount por Departamento* (Página 1).
- **Medida DAX:** `HTML_TT_02_Deptos` — 3 KPIs del área (`Activos`, `Desempeño Prom.`, `OKR Área`) + Top 4 colaboradores con fotos `66×66 px` y barras proporcionales.
- **Decisión:** Identificar a los referentes de cada departamento sin salir del Resumen Ejecutivo.

![tt_02_deptos](assets/2.png)

---

### 3. `tt_03_genero` — Equidad Salarial & Perfil Representativo (`760×560`)
- **Visual afectado:** Anillo *Distribución por Género* (Página 1).
- **Medida DAX:** `HTML_TT_03_Genero` — Foto `128×128 px`, Donut SVG de Clima, 3 KPIs (`Salario Prom.`, `Banda Mercado`, `Edad Promedio`) y barras OKR/Clima.
- **Decisión:** Auditar equidad salarial y percepción de clima por género.

![tt_03_genero](assets/3.png)

---

### 4. `tt_04_okr_comp` — Top 4 Cumplimiento OKR & Competencias (`760×560`)
- **Visual afectado:** Barras *OKR vs. Competencias por Departamento* (Página 2).
- **Medida DAX:** `HTML_TT_04_OKR_Comp` — 3 KPIs (`OKR Promedio`, `Competencias`, `Alto Potencial`) + Top 4 líderes OKR con fotos `66×66 px`.
- **Decisión:** Reconocer equipos y líderes de mayor ejecución de metas.

![tt_04_okr_comp](assets/4.png)

---

### 5. `tt_05_rotacion_mes` — Riesgo de Fuga y Rotación Mensual (`640×520`)
- **Visual afectado:** Combinado *Rotación Voluntaria vs. Involuntaria y Tasa %* (Página 3).
- **Medida DAX:** `HTML_TT_05_Rotacion` — Mes dinámico, badge por severidad (`CRÍTICO` / `ATENCIÓN` / `CONTROLADO`), Gauge semicircular SVG, 4 barras (`Retención`, `Voluntarias`, `Involuntarias`, `Clima`) y 4 KPIs (`Total Bajas`, `Sin Ascenso`, `Riesgo Fuga`, `eNPS`).
- **Decisión:** Detectar meses con picos de fuga voluntaria y activar entrevistas de retención.

![tt_05_rotacion_mes](assets/5.png)

---

### 6. `tt_06_asistencia` — Asistencia, Ausentismo & Top 6 Responsables (`740×520`)
- **Visual afectado:** Combinado *Evolución Mensual de Asistencia y Ausentismo %* (`p3_c4`, Página 3).
- **Medida DAX:** `HTML_TT_06_Asistencia` — Mes dinámico, Donut SVG de Asistencia, 3 barras comparativas (`Asistencia Real` vs. `Meta OKR 95%` vs. `Ausentismo`), 3 KPIs y Grid Top 6 filtrado estrictamente por `SUM(DiasLaborables) > 0`.
- **Decisión:** Validar cumplimiento mensual de jornada bajo Ley 139-97 y premiar puntualidad perfecta.

![tt_06_asistencia](assets/7.png)

---

### 7. `tt_07_nomina_presup` — Eficiencia de Nómina & Talento Clave (`760×560`)
- **Visual afectado:** Combinado *Nómina vs. Presupuesto* (Página 4).
- **Medida DAX:** `HTML_TT_07_Nomina` — Foto `124×124 px`, 3 KPIs (`Masa Salarial`, `Horas Extras`, `Salario Prom.`) y gráfico de 4 columnas verticales (`Liderazgo`, `Ejecución`, `Innovación`, `Competencias`).
- **Decisión:** Correlacionar ejecución presupuestaria mensual con el nivel de competencias del talento clave.

![tt_07_nomina_presup](assets/8.png)

---

### 8. `tt_08_banda_mercado` — Top 4 Salarios & Competitividad del Nivel (`760×560`)
- **Visual afectado:** Barras *Salario Promedio vs. Banda de Mercado* (Página 4).
- **Medida DAX:** `HTML_TT_08_Banda` — 3 KPIs (`Salario Prom.`, `Banda Mercado`, `Brecha Prom. %`) + Top 4 salarios con fotos `66×66 px`.
- **Decisión:** Detectar niveles jerárquicos desfasados frente al mercado dominicano.

![tt_08_banda_mercado](assets/9.png)

---

### 9. `tt_09_brecha_acad` — Riesgo K-Means por Nivel Académico (`760×560`)
- **Visual afectado:** Columnas *Brecha Salarial por Nivel Académico* (Página 6).
- **Medida DAX:** `HTML_TT_09_Brecha` — Gauge SVG de brecha, tarjeta del colaborador prioritario (`96×96 px`), 4 KPIs (`Riesgo Fuga`, `Subpagados`, `Inv. Retención`, `ROI Estimado`) y alerta de acción.
- **Decisión:** Priorizar ajustes salariales en perfiles profesionales/maestría con mayor ROI de retención.

![tt_09_brecha_acad](assets/10.png)

---

### 10. `tt_10_incidencias_tipo` — Severidad e Impacto Legal de Incidencias (`760×560`)
- **Visual afectado:** Barras *Incidencias por Tipo* (Página 7).
- **Medida DAX:** `HTML_TT_10_Incidencias` — Gauge SVG de criticidad, perfil de mayor impacto (`96×96 px`), 4 KPIs (`Incidencias`, `Críticos/MT`, `Días Perdidos`, `Costo Est.`) y alerta legal.
- **Decisión:** Escalar casos críticos al área Legal/RRHH y controlar costos por tipo de incidencia.

![tt_10_incidencias_tipo](assets/11.png)

---

### 11. `tt_11_competencias_p2` — Evaluación 9-Box & Radar de Competencias (`760×560`)
- **Visual afectado:** Visual *Competencias Clave / 9-Box* (Página 2).
- **Medida DAX:** `HTML_TT_11_Comp_P2` — Foto `124×124 px`, 3 KPIs (`Desempeño`, `OKR`, `Brecha Comp.`) y 4 columnas verticales (`LID`, `EJE`, `INN`, `PROM`).
- **Decisión:** Focalizar programas de liderazgo e innovación por área.

![tt_11_competencias_p2](assets/12.png)

---

### 12. `tt_12_motivos_baja` — Perfiles Impactados por Rotación & Estancamiento (`760×560`)
- **Visual afectado:** Barras *Motivos de Salida* (Página 3).
- **Medida DAX:** `HTML_TT_12_Motivos` — 3 KPIs (`Total Bajas`, `Voluntarias`, `Rotación %`) + Top 4 colaboradores con más meses sin ascenso (`66×66 px`).
- **Decisión:** Prevenir salidas por estancamiento atacando el motivo dominante.

![tt_12_motivos_baja](assets/13.png)

---

### 13. `tt_13_equidad_scatter` — Equidad Salarial • Perfil Referencia (`760×560`)
- **Visual afectado:** Dispersión *Equidad Salarial* (Página 4).
- **Medida DAX:** `HTML_TT_13_Equidad` — Tema oscuro ejecutivo, foto `128×128 px`, Donut SVG OKR, 3 KPIs (`Salario Prom.`, `Banda Mercado`, `Brecha %`) y barras OKR/Clima.
- **Decisión:** Validar casos puntuales de equidad interna vs. mercado.

![tt_13_equidad_scatter](assets/14.png)

---

### 14. `tt_14_beneficios_treemap` — Top 4 Inversión en Paquete de Beneficios (`760×560`)
- **Visual afectado:** Treemap *Distribución de Beneficios* (Página 4).
- **Medida DAX:** `HTML_TT_14_Beneficios` — 3 KPIs (`Inv. Beneficios`, `Masa Salarial`, `Beneficiarios`) + Top 4 cobertura con fotos `66×66 px`.
- **Decisión:** Evaluar el retorno del paquete de beneficios por departamento.

![tt_14_beneficios_treemap](assets/15.png)

---

### 15. `tt_15_incidencias_mes` — Top 4 Impacto por Incidencias del Período (`760×560`)
- **Visual afectado:** Combinado *Evolución Mensual de Incidencias y Días* (Página 7).
- **Medida DAX:** `HTML_TT_15_Inc_Mes` — 3 KPIs (`Incidencias`, `Días Perdidos`, `Costo Est.`) + Top 4 colaboradores con más días perdidos (`66×66 px`).
- **Decisión:** Detectar reincidencia mensual y picos de licencias o accidentes.

![tt_15_incidencias_mes](assets/16.png)

---

### 16. `tt_16_ficha_salario` — Ficha de Empleado y Top 5 Salarios (`940×660`)
- **Visual afectado:** Combinado *Evolución Salarial y Desempeño* (`p5_c1`, Página 5).
- **Medida DAX:** `HTML_TT_16_Ficha_Salario` — Foto principal gigante **`150×150 px`**, KPIs (`Salario Mensual`, `Antigüedad`, `OKR`), sparkline SVG `140×60` y Top 5 salarial (`68×68 px`).
- **Decisión:** Comparar al colaborador seleccionado frente al Top 5 salarial del área.

![tt_16_ficha_salario](assets/17.png)

---

### 17. `tt_17_ficha_historial` — Trayectoria del Empleado y Top 5 Experiencia (`940×660`)
- **Visual afectado:** Tabla *Historial de Puestos y Promociones* (`p5_t1`, Página 5).
- **Medida DAX:** `HTML_TT_17_Ficha_Historial` — Foto principal **`150×150 px`**, `TOPN(1)` dinámico por evento (sin repeticiones alfabéticas) y Top 5 permanencia (`68×68 px`).
- **Decisión:** Revisar historial de ascensos y antigüedad al evaluar promociones.

![tt_17_ficha_historial](assets/18.png)

---

### 18. `tt_18_ficha_eval` — Evaluación 360° y Top 5 Desempeño OKR (`940×660`)
- **Visual afectado:** Tabla *Certificaciones, Capacitaciones y Evaluaciones Clave* (`p5_t2`, Página 5).
- **Medida DAX:** `HTML_TT_18_Ficha_Eval` — Foto principal **`150×150 px`**, `TOPN(1)` dinámico por período (`2020-Q2`–`2026-Q4`) y Top 5 OKR (`68×68 px`).
- **Decisión:** Auditar quién lideró el desempeño en cada semestre evaluado.

![tt_18_ficha_eval](assets/19.png)

---

### 19. `tt_19_turnos_top10` — Control de Tardanzas por Turno y Top 10 (`980×680`)
- **Visual afectado:** Barras *Tardanzas por Turno* (Página 8).
- **Medida DAX:** `HTML_TT_19_Turnos_Top10` — Foto líder **`148×148 px`**, KPIs `26 px` (`Tardanzas`, `Prom. Min.`), control semanal de jornada y Top 10 tardanzas (`58×58 px`).
- **Decisión:** Corregir impuntualidad crítica en turnos Diurno, Vespertino y Mixto.

![tt_19_turnos_top10](assets/20.png)

---

### 20. `tt_20_tardanzas_hex_top10` — Jornada Extendida, Horas Extras y Top 10 (`980×680`)
- **Visual afectado:** Combinado *Tardanzas y Horas Extras* (Página 8).
- **Medida DAX:** `HTML_TT_20_Hex_Top10` — Foto líder **`148×148 px`**, KPIs `26 px` (`Horas Extras`, `Puntualidad`), control semanal y Top 10 horas extras (`58×58 px`).
- **Decisión:** Prevenir sobrecarga laboral y sobrecostos en horas extras.

![tt_20_tardanzas_hex_top10](assets/21.png)

---

### 21. `tt_21_estados_asist_top10` — Control de Asistencia, Turnos y Top 10 Puntualidad (`980×680`)
- **Visual afectado:** Anillo *Estados de Asistencia* (Página 8).
- **Medida DAX:** `HTML_TT_21_Puntualidad_Top10` — Foto líder **`148×148 px`**, KPIs `26 px` (`Asistencia`, `Tardanzas`), control semanal y Top 10 puntualidad (`58×58 px`).
- **Decisión:** Reconocer a los colaboradores con asistencia perfecta por estado y turno.

| Vista Principal `tt_21` | Detalle Ampliado Top 10 |
| :---: | :---: |
| ![tt_21_a](assets/22.png) | ![tt_21_b](assets/23.png) |

---

## 📚 9. 40 Preguntas de Negocio BI (Word y PDF)

Incluye la guía ejecutiva completa con **40 preguntas reales de negocio**, sus **respuestas verificadas con cifras del dataset limpio** y el **paso a paso exacto de cómo obtenerlas en Power BI**:

- 📄 **Word editable:** [`docs/40_Preguntas_Negocio_BI_Talento_RRHH_360.docx`](docs/40_Preguntas_Negocio_BI_Talento_RRHH_360.docx)
- 📕 **PDF ejecutivo:** [`docs/40_Preguntas_Negocio_BI_Talento_RRHH_360.pdf`](docs/40_Preguntas_Negocio_BI_Talento_RRHH_360.pdf)

---

## 👨‍💻 10. Autor y Contacto Oficial

<div align="center">

### **Ing. Juancito Peña Vizcaíno**
**Arquitecto Digital • Business Intelligence, Data Engineering, SQL Server & IA Aplicada**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/juancitopena/)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/JUANCITOPENA)
[![YouTube](https://img.shields.io/badge/YouTube-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@JuancitoPenaV)
[![Instagram](https://img.shields.io/badge/Instagram-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://www.instagram.com/juancitopenav/)
[![Facebook](https://img.shields.io/badge/Facebook-1877F2?style=for-the-badge&logo=facebook&logoColor=white)](https://www.facebook.com/juancitopenav)

---
*© 2026 Ing. Juancito Peña Vizcaíno — Proyecto Oficial **Talento & Gestión 360°** (Power BI PBIP/TMDL/PBIR + SQL Server ACID).*

</div>
