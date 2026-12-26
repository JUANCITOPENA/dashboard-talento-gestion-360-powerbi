<div align="center">

![Portada Dashboard RRHH 360° & Tooltips Dinámicos](assets/portada_dashboard_rrhh_360.jpg)

# 📊 TALENTO & GESTIÓN 360° — MANUAL COMPLETO DE INTELIGENCIA DE NEGOCIOS (BI)
### Plataforma Analítica End-to-End de RRHH, Desempeño 9-Box, Nómina, Retención K-Means, Incidencias MT y Horarios & Ponches (2020–2026)

![Power BI](https://img.shields.io/badge/Power%20BI-PBIP%20%7C%20PBIR%20%7C%20TMDL-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![SQL Server](https://img.shields.io/badge/SQL%20Server-ACID%20%26%20T--SQL-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![DAX](https://img.shields.io/badge/DAX-132%20Medidas%20%2B%20HTML%2FSVG-0D9488?style=for-the-badge)
![RLS](https://img.shields.io/badge/Seguridad-4%20Roles%20RLS%20Din%C3%A1micos-1E3A8A?style=for-the-badge)
![GitHub Actions](https://img.shields.io/badge/CI%2FCD-GitHub%20Actions%20%26%20Fabric-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)

> **Libro / Manual Técnico Paso a Paso** — Desde el diseño del Data Warehouse en SQL Server ACID y Excel multi-hoja, hasta la construcción de **9 páginas ejecutivas (16:9)**, **21 tooltips HTML/SVG de gran formato**, **132 medidas DAX**, **4 roles RLS** y **40 preguntas de negocio BI** adaptadas a **República Dominicana (RD$ y Ley 139-97)**.

</div>

---

## 📑 Tabla de Contenidos
1. [Introducción y Tipo de Proyecto](#-1-introducción-y-tipo-de-proyecto)
2. [Problemas de Negocio, Soluciones e Impacto](#-2-problemas-de-negocio-soluciones-e-impacto)
3. [Stack Tecnológico y Metodología](#-3-stack-tecnológico-y-metodología)
4. [Arquitectura del Data Warehouse y Set de Datos (0 Incongruencias)](#-4-arquitectura-del-data-warehouse-y-set-de-datos-0-incongruencias)
5. [Tutorial Paso a Paso Desde Cero (SQL → Modelo → DAX → HTML/SVG → RLS)](#-5-tutorial-paso-a-paso-desde-cero)
6. [Recorrido Completo: Las 9 Páginas del Dashboard](#-6-recorrido-completo-las-9-páginas-del-dashboard)
7. [Galería Completa: Los 21 Tooltips HTML/SVG Panorámicos](#-7-galería-completa-los-21-tooltips-htmlsvg-panorámicos)
8. [40 Preguntas de Negocio BI (Word y PDF)](#-8-40-preguntas-de-negocio-bi-word-y-pdf)
9. [Autor y Contacto Oficial](#-9-autor-y-contacto-oficial)

---

## 🧭 1. Introducción y Tipo de Proyecto

**Talento & Gestión 360°** es un proyecto **Enterprise Business Intelligence (BI) End-to-End** que transforma datos dispersos de Capital Humano en un **Cockpit Ejecutivo unificado** para Dirección General, Gerencia de RRHH, Finanzas y Operaciones.

- **Tipo de Proyecto:** Solución Analítica Corporativa End-to-End (Data Warehouse + Modelo Tabular + Reporte Modular PBIR + Seguridad RLS + CI/CD).
- **Período Analizado:** **2020 – 2026** (7 años de historia, **2,000 colaboradores** y **65,169 registros** limpios entre hechos y dimensiones).
- **Contexto Local:** Adaptado al mercado laboral de **República Dominicana**, con moneda **`RD$`**, **12 sucursales nacionales** y calendario oficial de feriados con traslados al lunes (**Ley 139-97**).

### 📌 Radiografía Ejecutiva del Dataset Auditado (0 Incongruencias)
| Indicador Corporativo | Valor Real Verificado | Origen en el Modelo |
| :--- | :---: | :--- |
| **Plantilla Histórica / Vigente** | **2,000** totales • **1,456** vigentes (**1,196** activos) | `Dim_Empleados` |
| **Tasa de Retención / Rotación** | **72.8%** Retención • **27.2%** Rotación (**544** bajas) | `[Tasa Retencion %]` / `[Indice Rotacion %]` |
| **Desempeño Promedio & OKR** | **3.89 / 5.0** • **74.1%** OKR • Clima **84.6%** | `Fact_Evaluaciones_KMeans` (4,403 filas) |
| **Asistencia Real (Ley 139-97)** | **98.2%** Asistencia • **1.8%** Ausentismo | `Fact_Nomina_Asistencia` (31,159 filas) |
| **Masa Salarial & Ejecución** | **RD$ 2,520M+** acumulados • Ejecución presupuestaria | `[Masa Salarial RD$]` |
| **Incidencias & Ponches 2026** | **2,636** incidencias válidas • **19,206** ponches | `Fact_Incidencias_Laborales` / `Fact_Asistencia_Horarios` |

---

## 🎯 2. Problemas de Negocio, Soluciones e Impacto

| 🚨 Problema de Negocio | ✅ Solución Implementada en Talento & Gestión 360° | 📈 Impacto Medible en el Negocio |
| :--- | :--- | :--- |
| **Datos fragmentados** entre nómina, evaluaciones, ponches e incidencias legales. | **Data Warehouse en Esquema Estrella** (5 Dimensiones + 5 Hechos) con integridad referencial ACID. | **100% fuente única de verdad**; reducción de horas de consolidación manual en Excel. |
| **Fuga silenciosa de talento clave** subpagado o estancado sin ascenso. | **Segmentación K-Means** en 4 cuadrantes (*Riesgo de Fuga, Estrellas Recientes, Estancados, En Desarrollo*) + cálculo de **ROI de retención**. | Detección proactiva de perfiles críticos >24m sin ascenso antes de que renuncien. |
| **Cálculo impreciso de ausentismo** por no considerar feriados locales. | Dimensión `Dim_Tiempo` con **feriados oficiales de RD (Ley 139-97)** y medidas DAX exactas de días laborables. | Control real de asistencia (**98.2%**) y puntualidad horaria por turno y sucursal. |
| **Tooltips genéricos sin contexto** que obligan a cambiar de página. | **21 Tooltips HTML/SVG de gran formato** (`760×560`, `940×660`, `980×680`) con fotos HD, donuts, gauges y rankings `TOPN` dinámicos. | Lectura ejecutiva instantánea al pasar el cursor sobre cualquier gráfico nativo. |
| **Falta de control de acceso por rol** en información salarial sensible. | **4 Roles RLS dinámicos** (`USERPRINCIPALNAME()`) en TMDL + tabla puente SQL Server. | Privacidad garantizada: cada gerente o empleado solo ve su alcance autorizado. |

---

## 🛠️ 3. Stack Tecnológico y Metodología

- **Base de Datos & ETL:** SQL Server (T-SQL ACID con `SET XACT_ABORT ON`, `TRY...CATCH`, PK/FK, `CHECK` e índices `NONCLUSTERED INCLUDE`) + Excel Multi-Hoja sincronizado (`data/DW_Talento_RRHH_2020_2026.xlsx`).
- **Modelado & BI:** Power BI Desktop en formato modular **PBIP + SemanticModel (TMDL) + Report (PBIR)**.
- **Lenguajes:** **DAX** (132 medidas), **Power Query (M)** (`Dim_Tiempo_Feriados_RD_2020_2026.pq`), **HTML5 / CSS3 / SVG** (Custom Visual `HTML Content`), **SQL** y **Python** (auditoría y calidad de datos).
- **Metodología:** **Kimball (Esquema en Estrella)** + **Storytelling con Datos (regla 60-30-10 WCAG AAA)** + **GitOps / CI/CD** (`.github/workflows/ci-cd-powerbi.yml`).

```text
┌─────────────────────────────┐      ┌──────────────────────────────────────────┐
│   ORÍGENES DE DATOS (2020-26)│      │         CAPA DE ALMACENAMIENTO           │
│ • SQL Server (ACID T-SQL)    │─────▶│ • DW_Talento_RRHH (5 Dim + 5 Fact)       │
│ • Excel Multi-Hoja (.xlsx)   │      │ • 0 Incongruencias • Ley 139-97 RD       │
└─────────────────────────────┘      └────────────────────┬─────────────────────┘
                                                          ▼
                                       ┌─────────────────────────────────────┐
                                       │   POWER BI (.pbip / TMDL / PBIR)    │
                                       │ • 132 Medidas DAX + 4 Roles RLS     │
                                       │ • 9 Páginas + 21 Tooltips HTML/SVG  │
                                       │ • CI/CD GitHub Actions -> Fabric    │
                                       └─────────────────────────────────────┘
```

---

## 🗄️ 4. Arquitectura del Data Warehouse y Set de Datos (0 Incongruencias)

El modelo cuenta con **10 tablas** (5 Dimensiones y 5 Tablas de Hechos) auditadas bajo reglas estrictas de calidad de datos:
- **0 registros** en tablas de hechos con fechas anteriores a `FechaIngreso` o posteriores a `FechaBaja`.
- **0 cargos operativos** (*Auxiliar, Operador, Almacén, Seguridad, Despacho*) en modalidad `Remoto` (corregidos a `Presencial`).
- **100% de cobertura** de ponches en `Fact_Asistencia_Horarios` para todos los empleados vigentes.
- **Vacaciones Programadas** normalizadas en estatus `Resuelto` (cero casos erróneos en investigación).

| Tabla | Tipo | Filas Limpias | Propósito Analítico |
| :--- | :---: | :---: | :--- |
| **`Dim_Empleados`** | Dimensión | **2,000** | Maestro de colaboradores, género, edad, salario, banda mercado, meses sin ascenso, estatus y `FotoURL` coherente. |
| **`Dim_Departamentos`** | Dimensión | **20** | Áreas corporativas y operativas con rangos salariales de referencia. |
| **`Dim_Sucursales`** | Dimensión | **12** | 4 en Gran Santo Domingo (*Piantini, Herrera, Megacentro, Villa Mella*) + 8 regionales de RD. |
| **`Dim_Cargos`** | Dimensión | **11** | Jerarquía salarial ordenada por `OrdenNivel`. |
| **`Dim_Tiempo`** | Dimensión | **2,557** | Calendario `2020–2026` con feriados oficiales de RD (**Ley 139-97**). |
| **`Fact_Nomina_Asistencia`** | Hechos | **31,159** | Granularidad mensual: salario base, horas extras, bonificaciones, beneficios, presupuesto, días laborables y ausencias. |
| **`Fact_Evaluaciones_KMeans`** | Hechos | **4,403** | Evaluaciones semestrales (`Q2`/`Q4`): desempeño, potencial, OKR, 5 competencias, clima, eNPS, cuadrante K-Means y ajuste sugerido. |
| **`Fact_Historial_Empleado`** | Hechos | **3,165** | Bitácora cronológica de ingresos, promociones y ajustes salariales. |
| **`Fact_Incidencias_Laborales`** | Hechos | **2,636** | Licencias médicas, accidentes laborales/in itinere, suspensiones, casos Ministerio de Trabajo (MT) y costos `RD$`. |
| **`Fact_Asistencia_Horarios`** | Hechos | **19,206** | Control diario de ponches 2026: turno, hora programada vs. real, minutos de tardanza, horas extras y estado. |

---

## 🛠️ 5. Tutorial Paso a Paso Desde Cero

### Paso 1: Crear la Base de Datos en SQL Server (o conectar Excel)
1. En **SQL Server Management Studio (SSMS)** ejecuta en orden:
   - `sql/DW_Talento_RRHH_SQLServer_2020_2026.sql` (crea la BD `DW_Talento_RRHH`, las 9 tablas base y carga las **45,963 filas** limpias bajo transacción ACID).
   - `sql/Fact_Asistencia_Horarios_SQLServer.sql` (crea y carga los **19,206 ponches** con índice `IX_Fact_Asist_Fecha_Estado`).
   - `sql/Auditoria_Nomina_Rotacion_Sucursales.sql` y `sql/Seguridad_RLS_MultiSucursal_SQLServer.sql`.
2. **Alternativa sin SQL Server:** Abre `powerbi/Talento_RRHH_360/Talento_RRHH_360.pbip` en Power BI Desktop — el parámetro compartido `OrigenExcel` en `expressions.tmdl` apunta directamente a `data/DW_Talento_RRHH_2020_2026.xlsx`.

### Paso 2: Modelo Estrella y Relaciones (`relationships.tmdl`)
Todas las relaciones son **`1:*` con dirección de filtro única (`Dim → Fact`)** evitando rutas ambiguas:
- `Dim_Empleados[EmpleadoSK]` → las 5 tablas de hechos (`Fact_Nomina_Asistencia`, `Fact_Evaluaciones_KMeans`, `Fact_Historial_Empleado`, `Fact_Incidencias_Laborales`, `Fact_Asistencia_Horarios`).
- `Dim_Tiempo[FechaKey]` → `Fact_Nomina_Asistencia`, `Fact_Evaluaciones_KMeans`, `Fact_Incidencias_Laborales` y `Fact_Asistencia_Horarios`.
- `Dim_Departamentos`, `Dim_Sucursales` y `Dim_Cargos` → `Dim_Empleados`.

### Paso 3: Medidas DAX Core y Plantillas HTML Content / SVG (`_Medidas_DAX.tmdl`)
El proyecto incluye **132 medidas DAX** organizadas en carpetas de visualización (`01. Headcount y Rotación`, `02. Evaluación y Clima`, `03. Nómina y Compensación`, `04. Retención K-Means`, `05. Tarjetas HTML Content`, `07. Incidencias y Cumplimiento Laboral`, `08. Asistencia y Horarios`, `09. Tooltips HTML Storytelling`).

**Ejemplos de Medidas DAX Core:**
```dax
// Asistencia y Ausentismo sobre días laborables oficiales RD (Ley 139-97)
Tasa Ausentismo % =
COALESCE(
    DIVIDE(SUM(Fact_Nomina_Asistencia[DiasAusencia]), SUM(Fact_Nomina_Asistencia[DiasLaborables]), 0),
    0
)

Puntualidad Asistencia % = 1 - [Tasa Ausentismo %]

// Formateo monetario obligatorio RD$
Costo Incidencias RD$ =
"RD$ " & FORMAT(COALESCE(SUM(Fact_Incidencias_Laborales[CostoEstimadoRD]), 0), "#,##0")
```

**Ejemplo de Medida HTML Content / SVG Dinámica (Tooltip `HTML_TT_06_Asistencia`):**
```dax
HTML_TT_06_Asistencia =
VAR MesSel = SELECTEDVALUE(Dim_Tiempo[MesNombre], "Todos los meses")
VAR AsisNum = COALESCE([Puntualidad Asistencia %], 0)
VAR AsisPct = MIN(100, MAX(0, ROUND(AsisNum * 100, 1)))
VAR DashLen = ROUND(AsisPct * 2.513, 1)
VAR Top6 =
    CONCATENATEX(
        TOPN(6, FILTER(VALUES(Dim_Empleados[EmpleadoSK]),
            CALCULATE(SUM(Fact_Nomina_Asistencia[DiasLaborables])) > 0 && [Puntualidad Asistencia %] > 0),
            [Puntualidad Asistencia %], DESC, Dim_Empleados[EmpleadoSK], ASC),
        "<div style='display:flex;align-items:center;gap:8px;'>" &
        "<img src='" & CALCULATE(MAX(Dim_Empleados[FotoURL])) & "' style='width:42px;height:42px;border-radius:10px;'/>" &
        "<div><b>" & CALCULATE(MAX(Dim_Empleados[NombreCompleto])) & "</b></div></div>", ""
    )
RETURN
"<div style='position:fixed;inset:0;width:100%;height:100%;font-family:Segoe UI,sans-serif;background:#FFFFFF;padding:14px 18px;'>" &
"<!-- Donut SVG dinámico + 3 Barras OKR vs Real + Grid Top 6 -->" & Top6 & "</div>"
```

### Paso 4: Seguridad a Nivel de Fila (4 Roles RLS en `definition/roles/`)
- `RLS_Corporativo_Global.tmdl`: Acceso irrestricto para Dirección y RRHH Corporativo.
- `RLS_Gerente_Sucursal.tmdl`: Filtra dinámicamente `Dim_Sucursales` mediante `USERPRINCIPALNAME()`.
- `RLS_Gerente_Departamento.tmdl`: Restringe la visibilidad al departamento asignado.
- `RLS_Autoservicio_Empleado.tmdl`: Filtra `Dim_Empleados[CorreoCorporativo] = USERPRINCIPALNAME()`.

---

## 🖥️ 6. Recorrido Completo: Las 9 Páginas del Dashboard

Todas las páginas comparten un **Chrome ejecutivo fijo (1280×720, 16:9)**: barra lateral oscura `#1B263B` con `pageNavigator`, cabecera blanca con **4 slicers sincronizados** (`Año`, `Departamento`, `Sucursal`, `Modalidad`) y fila superior de **5 KPI Cards HTML**.

### 📊 Página 1: Resumen Ejecutivo (`pag_resumen`)
**Objetivo:** Visión panorámica de plantilla activa, altas vs. bajas, retención, distribución por departamento/género y resumen por sucursal.
- **Tooltips vinculados:** `tt_01_headcount`, `tt_02_deptos`, `tt_03_genero`.

![Página 1 - Resumen Ejecutivo](assets/Screenshot_1.png)

---

### 🎯 Página 2: Evaluación y Desempeño 9-Box (`pag_evaluacion`)
**Objetivo:** Matriz **9-Box** (Desempeño vs. Potencial), cumplimiento de metas **OKR**, competencias clave y tabla Top Talento con fotos.
- **Tooltips vinculados:** `tt_04_okr_comp`, `tt_11_competencias_p2`.

![Página 2 - Evaluación y Desempeño](assets/Screenshot_2.png)

---

### 🔄 Página 3: Clima Laboral, Rotación y Asistencia (`pag_clima`)
**Objetivo:** Seguimiento de Clima Organizacional, **eNPS**, rotación voluntaria vs. involuntaria, motivos de salida y evolución mensual de asistencia/ausentismo (Ley 139-97).
- **Tooltips vinculados:** `tt_05_rotacion_mes`, `tt_06_asistencia`, `tt_12_motivos_baja`.

![Página 3 - Clima y Rotación](assets/Screenshot_3.png)

---

### 💰 Página 4: Compensación, Nómina y Beneficios (`pag_nomina`)
**Objetivo:** Control de masa salarial en `RD$`, ejecución presupuestaria, competitividad frente a banda de mercado, horas extras, treemap de beneficios y dispersión de equidad salarial.
- **Tooltips vinculados:** `tt_07_nomina_presup`, `tt_08_banda_mercado`, `tt_13_equidad_scatter`, `tt_14_beneficios_treemap`.

![Página 4 - Nómina y Compensación](assets/Screenshot_4.png)

---

### 👤 Página 5: Ficha 360° e Historial del Empleado (`pag_ficha`)
**Objetivo:** Perfil individual interactivo con foto HD, antigüedad, trayectoria salarial/desempeño, historial de promociones y tabla de evaluaciones clave por período.
- **Tooltips vinculados:** `tt_16_ficha_salario`, `tt_17_ficha_historial`, `tt_18_ficha_eval`.

![Página 5 - Ficha Empleado 360](assets/Screenshot_5.png)

---

### 🛡️ Página 6: Talento, Riesgo de Fuga y Retención K-Means (`pag_retencion`)
**Objetivo:** Segmentación predictiva **K-Means** en 4 cuadrantes, brecha salarial por nivel académico, inversión mensual requerida para retención y **ROI estimado**.
- **Tooltips vinculados:** `tt_09_brecha_acad`.

![Página 6 - Talento y Retención K-Means](assets/Screenshot_6.png)

---

### ⚖️ Página 7: Incidencias Laborales y Ministerio de Trabajo (`pag_incidencias`)
**Objetivo:** Auditoría de licencias médicas, accidentes laborales/in itinere, suspensiones, casos críticos escalados al Ministerio de Trabajo (MT), días perdidos y costo financiero `RD$`.
- **Tooltips vinculados:** `tt_10_incidencias_tipo`, `tt_15_incidencias_mes`.

![Página 7 - Incidencias y MT](assets/Screenshot_7.png)

---

### 🕒 Página 8: Horarios, Turnos y Ponches (`pag_asistencia`)
**Objetivo:** Control operativo de puntualidad horaria, tardanzas por turno, horas extras diarias y bitácora detallada de ponches con cobertura del 100% en personal vigente.
- **Tooltips vinculados:** `tt_19_turnos_top10`, `tt_20_tardanzas_hex_top10`, `tt_21_estados_asist_top10`.

![Página 8 - Horarios y Ponches](assets/Screenshot_8.png)

---

### 👨‍💻 Página 9: Autor y Arquitectura del Proyecto (`pag_autor`)
**Objetivo:** Créditos oficiales del arquitecto BI (**Ing. Juancito Peña Vizcaíno**), resumen de arquitectura PBIP/TMDL/SQL Server y botones interactivos con íconos HD de redes sociales.

![Página 9 - Autor](assets/Screenshot_9.png)

---

## 🔍 7. Galería Completa: Los 21 Tooltips HTML/SVG Panorámicos

Cada gráfico nativo del reporte despliega un **Tooltip personalizado en HTML5/SVG** (configurado en `type: "Tooltip"`, `HiddenInViewMode`) con fotos de gran formato, gauges, donuts y rankings `TOPN` sin empates.

### 📌 Tooltips de Página 1 (`Resumen Ejecutivo`) y Página 2 (`Evaluación`)
- **`tt_01_headcount`** (`760×560`, foto `128px`, Donut OKR) • **`tt_02_deptos`** (`760×560`, Top 4 área con fotos `66px`) • **`tt_03_genero`** (`760×560`, Equidad + Donut Clima) • **`tt_04_okr_comp`** (`760×560`, Top 4 OKR) • **`tt_11_competencias_p2`** (`760×560`, 9-Box + 4 barras de competencias).

| Tooltip `tt_01` / `tt_02` | Tooltip `tt_03` / `tt_04` |
| :---: | :---: |
| ![Tooltip 1](assets/1.png) | ![Tooltip 2](assets/2.png) |
| ![Tooltip 3](assets/3.png) | ![Tooltip 4](assets/4.png) |

### 📌 Tooltips de Página 3 (`Clima y Rotación`) y Página 4 (`Nómina`)
- **`tt_05_rotacion_mes`** (`640×520`, Gauge + 4 barras + 4 KPIs) • **`tt_06_asistencia`** (`740×520`, Donut Asistencia + barras OKR 95% + Top 6 activo) • **`tt_07_nomina_presup`** (`760×560`, Masa salarial + 4 columnas competencias) • **`tt_08_banda_mercado`** (`760×560`, Top 4 salarios vs. banda) • **`tt_12_motivos_baja`** (`760×560`) • **`tt_13_equidad_scatter`** (`760×560`) • **`tt_14_beneficios_treemap`** (`760×560`).

| Tooltips Clima & Asistencia | Tooltips Nómina & Equidad |
| :---: | :---: |
| ![Tooltip 5](assets/5.png) | ![Tooltip 7](assets/7.png) |
| ![Tooltip 8](assets/8.png) | ![Tooltip 9](assets/9.png) |
| ![Tooltip 10](assets/10.png) | ![Tooltip 11](assets/11.png) |
| ![Tooltip 12](assets/12.png) | ![Tooltip 13](assets/13.png) |

### 📌 Tooltips de Página 5 (`Ficha Empleado`), Página 6 (`Retención`), Página 7 (`Incidencias`) y Página 8 (`Horarios`)
- **`tt_09_brecha_acad`** & **`tt_10_incidencias_tipo`** (`760×560`, Gauge SVG + colaborador prioritario `96px` + 4 KPIs) • **`tt_15_incidencias_mes`** (`760×560`, Top 4 días perdidos).
- **`tt_16_ficha_salario`**, **`tt_17_ficha_historial`**, **`tt_18_ficha_eval`** (`940×660`, foto principal **`150×150 px`**, fotos Top 5 **`68×68 px`**, `TOPN(1)` dinámico por período/evento).
- **`tt_19_turnos_top10`**, **`tt_20_tardanzas_hex_top10`**, **`tt_21_estados_asist_top10`** (`980×680`, foto principal **`148×148 px`**, fotos Top 10 **`58×58 px`**, KPIs `26 px`).

| Tooltips Retención & Incidencias | Tooltips Ficha 360° & Horarios Top 10 |
| :---: | :---: |
| ![Tooltip 14](assets/14.png) | ![Tooltip 15](assets/15.png) |
| ![Tooltip 16](assets/16.png) | ![Tooltip 17](assets/17.png) |
| ![Tooltip 18](assets/18.png) | ![Tooltip 19](assets/19.png) |
| ![Tooltip 20](assets/20.png) | ![Tooltip 21](assets/21.png) |
| ![Tooltip 22](assets/22.png) | ![Tooltip 23](assets/23.png) |

---

## 📚 8. 40 Preguntas de Negocio BI (Word y PDF)

Este repositorio incluye la guía ejecutiva completa con **40 preguntas clave de negocio**, sus **respuestas verificadas con cifras reales del dataset limpio** y el **paso a paso exacto de cómo obtener cada respuesta en Power BI**:

- 📄 **Versión Word editable:** [`docs/40_Preguntas_Negocio_BI_Talento_RRHH_360.docx`](docs/40_Preguntas_Negocio_BI_Talento_RRHH_360.docx)
- 📕 **Versión PDF ejecutiva:** [`docs/40_Preguntas_Negocio_BI_Talento_RRHH_360.pdf`](docs/40_Preguntas_Negocio_BI_Talento_RRHH_360.pdf)

---

## 👨‍💻 9. Autor y Contacto Oficial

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
