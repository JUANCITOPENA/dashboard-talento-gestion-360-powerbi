-- ============================================================================
-- SEGURIDAD ROW-LEVEL SECURITY (RLS) MULTI-SUCURSAL Y MULTI-DEPARTAMENTO
-- PROYECTO: TALENTO & GESTIÓN 360° (DW_Talento_RRHH)
-- ESTÁNDAR: ACID (SET XACT_ABORT ON + TRY/CATCH) + IDENTITY(1,1)
-- ============================================================================
SET NOCOUNT ON;
SET XACT_ABORT ON;

USE DW_Talento_RRHH;
GO

BEGIN TRY
    BEGIN TRANSACTION;

    IF OBJECT_ID('dbo.Sec_Usuario_Permisos_RLS', 'U') IS NULL
    BEGIN
        CREATE TABLE dbo.Sec_Usuario_Permisos_RLS (
            PermisoID        INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Sec_Usuario_Permisos_RLS PRIMARY KEY,
            CorreoUsuario    NVARCHAR(150) NOT NULL,
            RolRLS           NVARCHAR(50)  NOT NULL CONSTRAINT CK_Sec_RolRLS CHECK (RolRLS IN ('Corporativo_Global', 'Gerente_Sucursal', 'Gerente_Departamento', 'Autoservicio_Empleado')),
            SucursalID       INT NULL CONSTRAINT FK_Sec_RLS_Sucursal REFERENCES dbo.Dim_Sucursales(SucursalID),
            DepartamentoID   INT NULL CONSTRAINT FK_Sec_RLS_Departamento REFERENCES dbo.Dim_Departamentos(DepartamentoID),
            Activo           BIT NOT NULL CONSTRAINT DF_Sec_RLS_Activo DEFAULT (1),
            FechaCreacion    DATETIME2(0) NOT NULL CONSTRAINT DF_Sec_RLS_Fecha DEFAULT (SYSDATETIME()),
            CONSTRAINT UQ_Sec_RLS_Usuario_Alcance UNIQUE (CorreoUsuario, RolRLS, SucursalID, DepartamentoID)
        );

        CREATE NONCLUSTERED INDEX IX_Sec_RLS_Correo_Activo
            ON dbo.Sec_Usuario_Permisos_RLS (CorreoUsuario, Activo)
            INCLUDE (RolRLS, SucursalID, DepartamentoID);
    END;

    -- Carga inicial idempotente de usuarios corporativos y gerentes de ejemplo
    MERGE dbo.Sec_Usuario_Permisos_RLS AS tgt
    USING (
        VALUES
            (N'direccion.rrhh@empresa.do',     N'Corporativo_Global',   NULL, NULL),
            (N'gerente.piantini@empresa.do',   N'Gerente_Sucursal',     1,    NULL),
            (N'gerente.santiago@empresa.do',   N'Gerente_Sucursal',     5,    NULL),
            (N'gerente.ti@empresa.do',         N'Gerente_Departamento', NULL, 1),
            (N'gerente.ventas@empresa.do',     N'Gerente_Departamento', NULL, 3)
    ) AS src (CorreoUsuario, RolRLS, SucursalID, DepartamentoID)
    ON LOWER(LTRIM(RTRIM(tgt.CorreoUsuario))) = LOWER(LTRIM(RTRIM(src.CorreoUsuario)))
       AND tgt.RolRLS = src.RolRLS
       AND ISNULL(tgt.SucursalID, -1) = ISNULL(src.SucursalID, -1)
       AND ISNULL(tgt.DepartamentoID, -1) = ISNULL(src.DepartamentoID, -1)
    WHEN NOT MATCHED BY TARGET THEN
        INSERT (CorreoUsuario, RolRLS, SucursalID, DepartamentoID, Activo)
        VALUES (src.CorreoUsuario, src.RolRLS, src.SucursalID, src.DepartamentoID, 1);

    COMMIT TRANSACTION;
    PRINT 'Seguridad RLS Multi-Sucursal configurada correctamente.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;
    THROW;
END CATCH;
GO

CREATE OR ALTER VIEW dbo.vw_RLS_PermisosActivos
AS
SELECT
    p.PermisoID,
    LOWER(LTRIM(RTRIM(p.CorreoUsuario))) AS CorreoNormalizado,
    p.RolRLS,
    p.SucursalID,
    s.Sucursal,
    p.DepartamentoID,
    d.Departamento
FROM dbo.Sec_Usuario_Permisos_RLS p
LEFT JOIN dbo.Dim_Sucursales s ON p.SucursalID = s.SucursalID
LEFT JOIN dbo.Dim_Departamentos d ON p.DepartamentoID = d.DepartamentoID
WHERE p.Activo = 1;
GO
