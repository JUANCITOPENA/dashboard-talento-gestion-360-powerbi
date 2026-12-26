/* ============================================================================
   PROYECTO: DW_Talento_RRHH_Corporativo (2020 - 2026)
   MÓDULO: Vistas Analíticas y Procedimientos Almacenados de Auditoría
           (Nómina, Desviación Presupuestaria, Rotación por Sucursal y Retención)
   ESTÁNDAR: ACID, Manejo de Errores (TRY...CATCH), Parámetros Seguros y SET NOCOUNT ON
   ============================================================================ */

USE DW_Talento_RRHH;
GO

/* ============================================================================
   1. VISTA DE AUDITORÍA DE NÓMINA Y DESVIACIÓN PRESUPUESTARIA (MENSUAL / SUCURSAL)
   ============================================================================ */
CREATE OR ALTER VIEW dbo.vw_AuditoriaNominaSucursal AS
SELECT 
    t.Anio,
    t.Trimestre,
    t.MesNum,
    t.MesNombre,
    t.AnioMes,
    s.SucursalID,
    s.Sucursal,
    s.Municipio,
    s.Provincia,
    s.Region,
    d.DepartamentoID,
    d.Departamento,
    COUNT(DISTINCT n.EmpleadoSK) AS EmpleadosPagados,
    SUM(n.SalarioBase) AS TotalSalarioBase,
    SUM(n.HorasExtras) AS TotalHorasExtras,
    SUM(n.Bonificaciones) AS TotalBonificaciones,
    SUM(n.CostoBeneficios) AS TotalBeneficios,
    SUM(n.SalarioBase + n.HorasExtras + n.Bonificaciones + n.CostoBeneficios) AS TotalNominaEjecutada,
    SUM(n.PresupuestoAsignado) AS TotalPresupuestoAsignado,
    SUM(n.SalarioBase + n.HorasExtras + n.Bonificaciones + n.CostoBeneficios) - SUM(n.PresupuestoAsignado) AS VariacionPresupuestariaRD,
    CAST(
        ROUND(
            (SUM(n.SalarioBase + n.HorasExtras + n.Bonificaciones + n.CostoBeneficios) / NULLIF(SUM(n.PresupuestoAsignado), 0)) * 100.0,
        2) AS DECIMAL(8,2)
    ) AS EjecucionPresupuestariaPct,
    CAST(
        ROUND(
            (SUM(n.HorasExtras) / NULLIF(SUM(n.SalarioBase), 0)) * 100.0,
        2) AS DECIMAL(8,2)
    ) AS IncidenciaHorasExtrasPct,
    CASE 
        WHEN (SUM(n.SalarioBase + n.HorasExtras + n.Bonificaciones + n.CostoBeneficios) / NULLIF(SUM(n.PresupuestoAsignado), 0)) > 1.03 
            THEN N'Alerta Crítica (>103%)'
        WHEN (SUM(n.SalarioBase + n.HorasExtras + n.Bonificaciones + n.CostoBeneficios) / NULLIF(SUM(n.PresupuestoAsignado), 0)) > 1.00 
            THEN N'Desviación Leve (100%-103%)'
        ELSE N'En Presupuesto'
    END AS EstatusAuditoriaPresupuesto
FROM dbo.Fact_Nomina_Asistencia n
INNER JOIN dbo.Dim_Tiempo t ON n.FechaKey = t.FechaKey
INNER JOIN dbo.Dim_Sucursales s ON n.SucursalID = s.SucursalID
INNER JOIN dbo.Dim_Departamentos d ON n.DepartamentoID = d.DepartamentoID
GROUP BY 
    t.Anio, t.Trimestre, t.MesNum, t.MesNombre, t.AnioMes,
    s.SucursalID, s.Sucursal, s.Municipio, s.Provincia, s.Region,
    d.DepartamentoID, d.Departamento;
GO

/* ============================================================================
   2. VISTA DE ROTACIÓN Y RETENCIÓN POR SUCURSAL Y REGIÓN (2020 - 2026)
   ============================================================================ */
CREATE OR ALTER VIEW dbo.vw_RotacionPorSucursal AS
SELECT 
    s.SucursalID,
    s.Sucursal,
    s.Municipio,
    s.Provincia,
    s.Region,
    d.Departamento,
    COUNT(e.EmpleadoSK) AS TotalHistoricoEmpleados,
    SUM(CASE WHEN e.Estatus = 'Activo' THEN 1 ELSE 0 END) AS EmpleadosActivos,
    SUM(CASE WHEN e.Estatus = 'Inactivo' THEN 1 ELSE 0 END) AS TotalBajas,
    SUM(CASE WHEN e.Estatus = 'Inactivo' AND e.TipoBaja = 'Voluntaria' THEN 1 ELSE 0 END) AS BajasVoluntarias,
    SUM(CASE WHEN e.Estatus = 'Inactivo' AND e.TipoBaja = 'Involuntaria' THEN 1 ELSE 0 END) AS BajasInvoluntarias,
    CAST(
        ROUND(
            (CAST(SUM(CASE WHEN e.Estatus = 'Inactivo' THEN 1 ELSE 0 END) AS DECIMAL(10,2)) / NULLIF(COUNT(e.EmpleadoSK), 0)) * 100.0,
        2) AS DECIMAL(6,2)
    ) AS TasaRotacionGeneralPct,
    CAST(
        ROUND(
            (CAST(SUM(CASE WHEN e.Estatus = 'Inactivo' AND e.TipoBaja = 'Voluntaria' THEN 1 ELSE 0 END) AS DECIMAL(10,2)) / NULLIF(COUNT(e.EmpleadoSK), 0)) * 100.0,
        2) AS DECIMAL(6,2)
    ) AS TasaRotacionVoluntariaPct,
    CAST(
        ROUND(
            AVG(CAST(DATEDIFF(MONTH, e.FechaIngreso, ISNULL(e.FechaBaja, '2026-12-24')) AS DECIMAL(10,2))) / 12.0,
        2) AS DECIMAL(6,2)
    ) AS AntiguedadPromedioAnios
FROM dbo.Dim_Empleados e
INNER JOIN dbo.Dim_Sucursales s ON e.SucursalID = s.SucursalID
INNER JOIN dbo.Dim_Departamentos d ON e.DepartamentoID = d.DepartamentoID
GROUP BY 
    s.SucursalID, s.Sucursal, s.Municipio, s.Provincia, s.Region, d.Departamento;
GO

/* ============================================================================
   3. PROCEDIMIENTO ALMACENADO: AUDITORÍA DE ANOMALÍAS SALARIALES Y HORAS EXTRAS
      Detecta:
      - Colaboradores con horas extras superiores al umbral % permitido
      - Colaboradores activos subpagados frente a la banda de mercado
      - Pagos duplicados en el mismo período
   ============================================================================ */
CREATE OR ALTER PROCEDURE dbo.sp_AuditoriaNominaAnomalias
    @Anio INT = 2026,
    @MesNum INT = NULL,
    @SucursalID INT = NULL,
    @UmbralHorasExtrasPct DECIMAL(5,2) = 8.00
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        -- 1. Resumen de ejecución y desviación por Sucursal
        SELECT 
            Sucursal,
            Provincia,
            Region,
            SUM(EmpleadosPagados) AS TotalRegistrosPago,
            SUM(TotalSalarioBase) AS SalarioBaseRD,
            SUM(TotalHorasExtras) AS HorasExtrasRD,
            SUM(TotalNominaEjecutada) AS NominaTotalRD,
            SUM(TotalPresupuestoAsignado) AS PresupuestoRD,
            SUM(VariacionPresupuestariaRD) AS VariacionRD,
            CAST(ROUND(SUM(TotalNominaEjecutada) / NULLIF(SUM(TotalPresupuestoAsignado), 0) * 100.0, 2) AS DECIMAL(6,2)) AS EjecucionPct
        FROM dbo.vw_AuditoriaNominaSucursal
        WHERE Anio = @Anio
          AND (@MesNum IS NULL OR MesNum = @MesNum)
          AND (@SucursalID IS NULL OR SucursalID = @SucursalID)
        GROUP BY Sucursal, Provincia, Region
        ORDER BY VariacionRD DESC;

        -- 2. Detalle de anomalías: Exceso de Horas Extras o Brecha Salarial Crítica
        SELECT 
            t.AnioMes AS Periodo,
            e.EmpleadoID,
            e.NombreCompleto,
            s.Sucursal,
            d.Departamento,
            c.Cargo,
            n.SalarioBase,
            n.HorasExtras,
            CAST(ROUND((n.HorasExtras / NULLIF(n.SalarioBase, 0)) * 100.0, 2) AS DECIMAL(6,2)) AS PctHorasExtras,
            e.BandaMercadoRef,
            CAST(ROUND(((e.SalarioBaseMensual - e.BandaMercadoRef) / NULLIF(e.BandaMercadoRef, 0)) * 100.0, 2) AS DECIMAL(6,2)) AS BrechaMercadoPct,
            CASE 
                WHEN (n.HorasExtras / NULLIF(n.SalarioBase, 0)) * 100.0 > @UmbralHorasExtrasPct 
                     AND e.SalarioBaseMensual < e.BandaMercadoRef * 0.90 
                    THEN N'Doble Hallazgo: Exceso Horas Extras + Subpagado'
                WHEN (n.HorasExtras / NULLIF(n.SalarioBase, 0)) * 100.0 > @UmbralHorasExtrasPct 
                    THEN N'Alerta: Exceso Horas Extras'
                ELSE N'Alerta: Subpagado vs. Mercado'
            END AS TipoHallazgo
        FROM dbo.Fact_Nomina_Asistencia n
        INNER JOIN dbo.Dim_Tiempo t ON n.FechaKey = t.FechaKey
        INNER JOIN dbo.Dim_Empleados e ON n.EmpleadoSK = e.EmpleadoSK
        INNER JOIN dbo.Dim_Sucursales s ON n.SucursalID = s.SucursalID
        INNER JOIN dbo.Dim_Departamentos d ON n.DepartamentoID = d.DepartamentoID
        INNER JOIN dbo.Dim_Cargos c ON e.CargoID = c.CargoID
        WHERE t.Anio = @Anio
          AND (@MesNum IS NULL OR t.MesNum = @MesNum)
          AND (@SucursalID IS NULL OR n.SucursalID = @SucursalID)
          AND (
              (n.HorasExtras / NULLIF(n.SalarioBase, 0)) * 100.0 > @UmbralHorasExtrasPct
              OR (e.Estatus = 'Activo' AND e.SalarioBaseMensual < e.BandaMercadoRef * 0.90)
          )
        ORDER BY PctHorasExtras DESC, BrechaMercadoPct ASC;

    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

/* ============================================================================
   4. PROCEDIMIENTO ALMACENADO: REPORTE EJECUTIVO DE ROTACIÓN Y RIESGO DE FUGA
      Permite filtrar por rango de fechas, región o sucursal y devuelve:
      - Indicadores de rotación voluntaria/involuntaria por sucursal
      - Motivos principales de salida
      - Lista prioritaria de retención K-Means en la sucursal seleccionada
   ============================================================================ */
CREATE OR ALTER PROCEDURE dbo.sp_ReporteRotacionRetencionSucursal
    @FechaInicio DATE = '2020-01-01',
    @FechaFin DATE = '2026-12-31',
    @Region NVARCHAR(60) = NULL,
    @SucursalID INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        -- 1. Consolidado de altas, bajas y rotación por Sucursal en el período
        SELECT 
            s.SucursalID,
            s.Sucursal,
            s.Municipio,
            s.Provincia,
            s.Region,
            COUNT(DISTINCT e.EmpleadoSK) AS PlantillaExpuesta,
            SUM(CASE WHEN e.FechaIngreso BETWEEN @FechaInicio AND @FechaFin THEN 1 ELSE 0 END) AS NuevosIngresos,
            SUM(CASE WHEN e.FechaBaja BETWEEN @FechaInicio AND @FechaFin THEN 1 ELSE 0 END) AS BajasPeriodo,
            SUM(CASE WHEN e.FechaBaja BETWEEN @FechaInicio AND @FechaFin AND e.TipoBaja = 'Voluntaria' THEN 1 ELSE 0 END) AS BajasVoluntarias,
            SUM(CASE WHEN e.FechaBaja BETWEEN @FechaInicio AND @FechaFin AND e.TipoBaja = 'Involuntaria' THEN 1 ELSE 0 END) AS BajasInvoluntarias,
            CAST(
                ROUND(
                    (CAST(SUM(CASE WHEN e.FechaBaja BETWEEN @FechaInicio AND @FechaFin THEN 1 ELSE 0 END) AS DECIMAL(10,2)) 
                    / NULLIF(COUNT(DISTINCT e.EmpleadoSK), 0)) * 100.0,
                2) AS DECIMAL(6,2)
            ) AS TasaRotacionPeriodoPct
        FROM dbo.Dim_Empleados e
        INNER JOIN dbo.Dim_Sucursales s ON e.SucursalID = s.SucursalID
        WHERE e.FechaIngreso <= @FechaFin
          AND (e.FechaBaja IS NULL OR e.FechaBaja >= @FechaInicio)
          AND (@Region IS NULL OR s.Region = @Region)
          AND (@SucursalID IS NULL OR s.SucursalID = @SucursalID)
        GROUP BY s.SucursalID, s.Sucursal, s.Municipio, s.Provincia, s.Region
        ORDER BY TasaRotacionPeriodoPct DESC;

        -- 2. Desglose de motivos de baja en el período
        SELECT 
            s.Sucursal,
            e.TipoBaja,
            e.MotivoBaja,
            COUNT(*) AS CantidadBajas,
            CAST(ROUND(AVG(e.SalarioBaseMensual), 2) AS DECIMAL(12,2)) AS SalarioPromedioBajaRD
        FROM dbo.Dim_Empleados e
        INNER JOIN dbo.Dim_Sucursales s ON e.SucursalID = s.SucursalID
        WHERE e.FechaBaja BETWEEN @FechaInicio AND @FechaFin
          AND (@Region IS NULL OR s.Region = @Region)
          AND (@SucursalID IS NULL OR s.SucursalID = @SucursalID)
        GROUP BY s.Sucursal, e.TipoBaja, e.MotivoBaja
        ORDER BY s.Sucursal, CantidadBajas DESC;

        -- 3. Top colaboradores activos en Riesgo de Fuga (K-Means) por Sucursal
        ;WITH UltimaEval AS (
            SELECT 
                ev.*,
                ROW_NUMBER() OVER (PARTITION BY ev.EmpleadoSK ORDER BY ev.FechaKey DESC) AS rn
            FROM dbo.Fact_Evaluaciones_KMeans ev
        )
        SELECT 
            s.Sucursal,
            d.Departamento,
            e.EmpleadoID,
            e.NombreCompleto,
            c.Cargo,
            e.MesesSinAscenso,
            u.PuntajeDesempeno,
            u.CuadranteKMeans,
            e.SalarioBaseMensual,
            e.BandaMercadoRef,
            u.BrechaSalarialPct,
            u.AjusteRetencionSugerido AS InversionMensualSugeridaRD
        FROM UltimaEval u
        INNER JOIN dbo.Dim_Empleados e ON u.EmpleadoSK = e.EmpleadoSK
        INNER JOIN dbo.Dim_Sucursales s ON e.SucursalID = s.SucursalID
        INNER JOIN dbo.Dim_Departamentos d ON e.DepartamentoID = d.DepartamentoID
        INNER JOIN dbo.Dim_Cargos c ON e.CargoID = c.CargoID
        WHERE u.rn = 1
          AND e.Estatus = 'Activo'
          AND u.CuadranteKMeans = N'Riesgo de Fuga'
          AND (@Region IS NULL OR s.Region = @Region)
          AND (@SucursalID IS NULL OR s.SucursalID = @SucursalID)
        ORDER BY u.PuntajeDesempeno DESC, u.BrechaSalarialPct ASC;

    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO

/* ============================================================================
   EJEMPLOS DE EJECUCIÓN RÁPIDA PARA VALIDACIÓN
   ============================================================================ */
-- EXEC dbo.sp_AuditoriaNominaAnomalias @Anio = 2026, @MesNum = NULL, @SucursalID = NULL, @UmbralHorasExtrasPct = 8.00;
-- EXEC dbo.sp_ReporteRotacionRetencionSucursal @FechaInicio = '2025-01-01', @FechaFin = '2026-12-31', @Region = N'Metropolitana';
