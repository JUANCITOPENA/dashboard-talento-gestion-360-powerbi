# Estructura de Carpetas `.pbip` / TMDL y Configuración CI/CD con GitHub

## 1. Estructura Recomendada del Repositorio en GitHub
Al guardar el proyecto en Power BI Desktop como **Proyecto de Power BI (`.pbip`)** habilitando el formato **TMDL (Tabular Model Definition Language)** en *Archivo -> Opciones -> Características de versión preliminar*, tu repositorio debe quedar organizado así:

```text
proyecto-rrhh-talento360/
├── .github/
│   └── workflows/
│       └── ci-cd-powerbi.yml                  # Pipeline automático de validación y despliegue
├── sql/
│   ├── DW_Talento_RRHH_SQLServer_2020_2026.sql
│   └── Auditoria_Nomina_Rotacion_Sucursales.sql
├── docs/
│   └── Arquitectura_Enterprise_Fabric_Gateway_CICD.md
├── powerbi/
│   └── Talento_RRHH_360/
│       ├── Talento_RRHH_360.pbip              # Archivo puntero principal del proyecto
│       ├── .gitignore                         # Ignora caché local (.abf, SecurityBindings)
│       ├── Talento_RRHH_360.SemanticModel/
│       │   ├── definition.pbism
│       │   └── definition/
│       │       ├── database.tmdl
│       │       ├── model.tmdl                 # Configuración global del modelo y culturas
│       │       ├── relationships.tmdl         # Relaciones 1:* (Dim -> Fact) en texto plano
│       │       ├── roles/
│       │       │   └── RLS_GerenteSucursal.tmdl # Reglas de seguridad por filas (RLS)
│       │       └── tables/
│       │           ├── Dim_Empleados.tmdl
│       │           ├── Dim_Departamentos.tmdl
│       │           ├── Dim_Sucursales.tmdl
│       │           ├── Dim_Cargos.tmdl
│       │           ├── Dim_Tiempo.tmdl
│       │           ├── Fact_Nomina_Asistencia.tmdl
│       │           ├── Fact_Evaluaciones_KMeans.tmdl
│       │           ├── Fact_Historial_Empleado.tmdl
│       │           └── _Medidas_DAX.tmdl      # Tabla dedicada de medidas DAX y HTML KPIs
│       └── Talento_RRHH_360.Report/
│           ├── definition.pbir
│           ├── report.json                    # Definición visual de las 6 páginas
│           └── StaticResources/
│               └── SharedResources/           # Logotipos e íconos corporativos embebidos
└── README.md
```

---

## 2. Ejemplo de Archivo `relationships.tmdl` (Control de Versiones Legible)
Con **TMDL**, cada cambio en relaciones o medidas DAX se audita línea por línea en los *Pull Requests* de GitHub:

```tmdl
relationship Rel_Tiempo_Nomina
	fromColumn: Fact_Nomina_Asistencia.FechaKey
	toColumn: Dim_Tiempo.FechaKey

relationship Rel_Tiempo_Evaluaciones
	fromColumn: Fact_Evaluaciones_KMeans.FechaKey
	toColumn: Dim_Tiempo.FechaKey

relationship Rel_Empleados_Nomina
	fromColumn: Fact_Nomina_Asistencia.EmpleadoSK
	toColumn: Dim_Empleados.EmpleadoSK

relationship Rel_Empleados_Evaluaciones
	fromColumn: Fact_Evaluaciones_KMeans.EmpleadoSK
	toColumn: Dim_Empleados.EmpleadoSK

relationship Rel_Empleados_Historial
	fromColumn: Fact_Historial_Empleado.EmpleadoSK
	toColumn: Dim_Empleados.EmpleadoSK

relationship Rel_Departamentos_Empleados
	fromColumn: Dim_Empleados.DepartamentoID
	toColumn: Dim_Departamentos.DepartamentoID

relationship Rel_Sucursales_Empleados
	fromColumn: Dim_Empleados.SucursalID
	toColumn: Dim_Sucursales.SucursalID

relationship Rel_Cargos_Empleados
	fromColumn: Dim_Empleados.CargoID
	toColumn: Dim_Cargos.CargoID
```

---

## 3. Secretos Requeridos en GitHub (`Settings -> Secrets and variables -> Actions`)
Para que el archivo `ci-cd-powerbi.yml` sincronice automáticamente tus áreas de trabajo de Power BI / Microsoft Fabric al hacer *push* a `dev` o `main`:

| **Nombre del Secreto en GitHub** | **Descripción** |
|---|---|
| `AZURE_TENANT_ID` | ID del inquilino (Tenant) de Microsoft Entra ID (Azure AD). |
| `AZURE_CLIENT_ID` | ID de aplicación del **Service Principal** autorizado en el Portal de Administración de Fabric. |
| `AZURE_CLIENT_SECRET` | Secreto de cliente generado para el Service Principal. |
| `FABRIC_WORKSPACE_DEV_ID` | GUID del área de trabajo de Desarrollo (`RRHH-Analitica-DEV`). |
| `FABRIC_WORKSPACE_PROD_ID` | GUID del área de trabajo de Producción (`RRHH-Analitica-PROD`). |

### Pasos de Activación en el Portal de Administración de Power BI / Fabric
1. Habilitar **Los usuarios pueden sincronizar elementos del área de trabajo con sus repositorios de Git**.
2. Habilitar **Las entidades de servicio (Service Principals) pueden usar las API públicas de Fabric**.
3. Agregar el **Service Principal** como **Administrador** en ambos workspaces (`DEV` y `PROD`).
