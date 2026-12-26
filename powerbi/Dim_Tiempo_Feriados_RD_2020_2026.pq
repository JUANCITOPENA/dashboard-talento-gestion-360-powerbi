// ============================================================================
// TABLA DE CALENDARIO EXTENDIDA (2020 - 2026) EN POWER QUERY (M)
// Incluye: Días Feriados Oficiales de República Dominicana (Ley 139-97 / MT)
//          Cálculo automático de Fines de Semana, Feriados y Días Laborables
// Uso: En Power BI Desktop -> Transformar datos -> Nueva consulta -> Consulta en blanco -> Editor avanzado
// ============================================================================
let
    FechaInicio = #date(2020, 1, 1),
    FechaFin = #date(2026, 12, 31),
    CantidadDias = Duration.Days(FechaFin - FechaInicio) + 1,
    ListaFechas = List.Dates(FechaInicio, CantidadDias, #duration(1, 0, 0, 0)),
    TablaBase = Table.FromList(ListaFechas, Splitter.SplitByNothing(), {"Fecha"}, null, ExtraValues.Error),
    TipoFecha = Table.TransformColumnTypes(TablaBase, {{"Fecha", type date}}),

    // Catálogo de Feriados Oficiales República Dominicana (2020 - 2026) con traslados Ley 139-97
    FeriadosRD = #table(
        type table [Fecha = date, NombreFeriado = text, TipoFeriado = text],
        {
            // 2020
            {#date(2020, 1, 1), "Año Nuevo", "Inamovible"},
            {#date(2020, 1, 6), "Día de los Santos Reyes", "Inamovible"},
            {#date(2020, 1, 21), "Día de Nuestra Señora de la Altagracia", "Inamovible"},
            {#date(2020, 1, 26), "Natalicio de Juan Pablo Duarte", "Inamovible"},
            {#date(2020, 2, 27), "Día de la Independencia Nacional", "Inamovible"},
            {#date(2020, 4, 10), "Viernes Santo", "Religioso"},
            {#date(2020, 5, 4), "Día del Trabajo (Trasladado del 1 mayo)", "Trasladado Ley 139-97"},
            {#date(2020, 6, 11), "Corpus Christi", "Religioso"},
            {#date(2020, 8, 16), "Día de la Restauración", "Inamovible"},
            {#date(2020, 9, 24), "Día de Nuestra Señora de las Mercedes", "Inamovible"},
            {#date(2020, 11, 9), "Día de la Constitución (Trasladado del 6 nov)", "Trasladado Ley 139-97"},
            {#date(2020, 12, 25), "Día de Navidad", "Inamovible"},
            // 2021
            {#date(2021, 1, 1), "Año Nuevo", "Inamovible"},
            {#date(2021, 1, 4), "Día de los Santos Reyes (Trasladado del 6 ene)", "Trasladado Ley 139-97"},
            {#date(2021, 1, 21), "Día de Nuestra Señora de la Altagracia", "Inamovible"},
            {#date(2021, 1, 25), "Natalicio de Juan Pablo Duarte (Trasladado del 26 ene)", "Trasladado Ley 139-97"},
            {#date(2021, 2, 27), "Día de la Independencia Nacional", "Inamovible"},
            {#date(2021, 4, 2), "Viernes Santo", "Religioso"},
            {#date(2021, 5, 1), "Día del Trabajo", "Inamovible"},
            {#date(2021, 6, 3), "Corpus Christi", "Religioso"},
            {#date(2021, 8, 16), "Día de la Restauración", "Inamovible"},
            {#date(2021, 9, 24), "Día de Nuestra Señora de las Mercedes", "Inamovible"},
            {#date(2021, 11, 6), "Día de la Constitución", "Inamovible"},
            {#date(2021, 12, 25), "Día de Navidad", "Inamovible"},
            // 2022
            {#date(2022, 1, 1), "Año Nuevo", "Inamovible"},
            {#date(2022, 1, 10), "Día de los Santos Reyes (Trasladado del 6 ene)", "Trasladado Ley 139-97"},
            {#date(2022, 1, 21), "Día de Nuestra Señora de la Altagracia", "Inamovible"},
            {#date(2022, 1, 24), "Natalicio de Juan Pablo Duarte (Trasladado del 26 ene)", "Trasladado Ley 139-97"},
            {#date(2022, 2, 27), "Día de la Independencia Nacional", "Inamovible"},
            {#date(2022, 4, 15), "Viernes Santo", "Religioso"},
            {#date(2022, 5, 2), "Día del Trabajo (Trasladado del 1 mayo)", "Trasladado Ley 139-97"},
            {#date(2022, 6, 16), "Corpus Christi", "Religioso"},
            {#date(2022, 8, 16), "Día de la Restauración", "Inamovible"},
            {#date(2022, 9, 24), "Día de Nuestra Señora de las Mercedes", "Inamovible"},
            {#date(2022, 11, 6), "Día de la Constitución", "Inamovible"},
            {#date(2022, 12, 25), "Día de Navidad", "Inamovible"},
            // 2023
            {#date(2023, 1, 1), "Año Nuevo", "Inamovible"},
            {#date(2023, 1, 9), "Día de los Santos Reyes (Trasladado del 6 ene)", "Trasladado Ley 139-97"},
            {#date(2023, 1, 21), "Día de Nuestra Señora de la Altagracia", "Inamovible"},
            {#date(2023, 1, 30), "Natalicio de Juan Pablo Duarte (Trasladado del 26 ene)", "Trasladado Ley 139-97"},
            {#date(2023, 2, 27), "Día de la Independencia Nacional", "Inamovible"},
            {#date(2023, 4, 7), "Viernes Santo", "Religioso"},
            {#date(2023, 5, 1), "Día del Trabajo", "Inamovible"},
            {#date(2023, 6, 8), "Corpus Christi", "Religioso"},
            {#date(2023, 8, 16), "Día de la Restauración", "Inamovible"},
            {#date(2023, 9, 24), "Día de Nuestra Señora de las Mercedes", "Inamovible"},
            {#date(2023, 11, 6), "Día de la Constitución", "Inamovible"},
            {#date(2023, 12, 25), "Día de Navidad", "Inamovible"},
            // 2024
            {#date(2024, 1, 1), "Año Nuevo", "Inamovible"},
            {#date(2024, 1, 6), "Día de los Santos Reyes", "Inamovible"},
            {#date(2024, 1, 21), "Día de Nuestra Señora de la Altagracia", "Inamovible"},
            {#date(2024, 1, 29), "Natalicio de Juan Pablo Duarte (Trasladado del 26 ene)", "Trasladado Ley 139-97"},
            {#date(2024, 2, 27), "Día de la Independencia Nacional", "Inamovible"},
            {#date(2024, 3, 29), "Viernes Santo", "Religioso"},
            {#date(2024, 4, 29), "Día del Trabajo (Trasladado del 1 mayo)", "Trasladado Ley 139-97"},
            {#date(2024, 5, 30), "Corpus Christi", "Religioso"},
            {#date(2024, 8, 16), "Día de la Restauración", "Inamovible"},
            {#date(2024, 9, 24), "Día de Nuestra Señora de las Mercedes", "Inamovible"},
            {#date(2024, 11, 4), "Día de la Constitución (Trasladado del 6 nov)", "Trasladado Ley 139-97"},
            {#date(2024, 12, 25), "Día de Navidad", "Inamovible"},
            // 2025 (Oficial Ministerio de Trabajo RD)
            {#date(2025, 1, 1), "Año Nuevo", "Inamovible"},
            {#date(2025, 1, 6), "Día de los Santos Reyes", "Inamovible"},
            {#date(2025, 1, 21), "Día de Nuestra Señora de la Altagracia", "Inamovible"},
            {#date(2025, 1, 26), "Natalicio de Juan Pablo Duarte", "Inamovible"},
            {#date(2025, 2, 27), "Día de la Independencia Nacional", "Inamovible"},
            {#date(2025, 4, 18), "Viernes Santo", "Religioso"},
            {#date(2025, 5, 5), "Día del Trabajo (Trasladado del 1 mayo)", "Trasladado Ley 139-97"},
            {#date(2025, 6, 19), "Corpus Christi", "Religioso"},
            {#date(2025, 8, 16), "Día de la Restauración", "Inamovible"},
            {#date(2025, 9, 24), "Día de Nuestra Señora de las Mercedes", "Inamovible"},
            {#date(2025, 11, 10), "Día de la Constitución (Trasladado del 6 nov)", "Trasladado Ley 139-97"},
            {#date(2025, 12, 25), "Día de Navidad", "Inamovible"},
            // 2026 (Oficial Ministerio de Trabajo RD)
            {#date(2026, 1, 1), "Año Nuevo", "Inamovible"},
            {#date(2026, 1, 5), "Día de los Santos Reyes (Trasladado del 6 ene)", "Trasladado Ley 139-97"},
            {#date(2026, 1, 21), "Día de Nuestra Señora de la Altagracia", "Inamovible"},
            {#date(2026, 1, 26), "Natalicio de Juan Pablo Duarte", "Inamovible"},
            {#date(2026, 2, 27), "Día de la Independencia Nacional", "Inamovible"},
            {#date(2026, 4, 3), "Viernes Santo", "Religioso"},
            {#date(2026, 5, 4), "Día del Trabajo (Trasladado del 1 mayo)", "Trasladado Ley 139-97"},
            {#date(2026, 6, 4), "Corpus Christi", "Religioso"},
            {#date(2026, 8, 16), "Día de la Restauración", "Inamovible"},
            {#date(2026, 9, 24), "Día de Nuestra Señora de las Mercedes", "Inamovible"},
            {#date(2026, 11, 9), "Día de la Constitución (Trasladado del 6 nov)", "Trasladado Ley 139-97"},
            {#date(2026, 12, 25), "Día de Navidad", "Inamovible"}
        }
    ),

    // Combinar calendario con feriados oficiales
    Combinado = Table.NestedJoin(TipoFecha, {"Fecha"}, FeriadosRD, {"Fecha"}, "FeriadoInfo", JoinKind.LeftOuter),
    Expandido = Table.ExpandTableColumn(Combinado, "FeriadoInfo", {"NombreFeriado", "TipoFeriado"}, {"NombreFeriado", "TipoFeriado"}),

    // Columnas de atributos temporales
    AddFechaKey = Table.AddColumn(Expandido, "FechaKey", each Date.Year([Fecha]) * 10000 + Date.Month([Fecha]) * 100 + Date.Day([Fecha]), Int64.Type),
    AddAnio = Table.AddColumn(AddFechaKey, "Anio", each Date.Year([Fecha]), Int64.Type),
    AddTrimestre = Table.AddColumn(AddAnio, "Trimestre", each "Q" & Number.ToText(Date.QuarterOfYear([Fecha])), type text),
    AddMesNum = Table.AddColumn(AddTrimestre, "MesNum", each Date.Month([Fecha]), Int64.Type),
    AddMesNombre = Table.AddColumn(AddMesNum, "MesNombre", each Text.Proper(Date.MonthName([Fecha], "es-DO")), type text),
    AddMesCorto = Table.AddColumn(AddMesNombre, "MesCorto", each Text.Start([MesNombre], 3), type text),
    AddAnioMes = Table.AddColumn(AddMesCorto, "AnioMes", each Date.ToText([Fecha], "yyyy-MM"), type text),
    AddDiaSemanaNum = Table.AddColumn(AddAnioMes, "DiaSemanaNum", each Date.DayOfWeek([Fecha], Day.Monday) + 1, Int64.Type),
    AddDiaSemanaNombre = Table.AddColumn(AddDiaSemanaNum, "DiaSemanaNombre", each Text.Proper(Date.DayOfWeekName([Fecha], "es-DO")), type text),

    // Indicadores de Fin de Semana, Feriado y Día Laborable Exacto (Lunes a Viernes no feriado)
    AddEsFinSemana = Table.AddColumn(AddDiaSemanaNombre, "EsFinDeSemana", each if [DiaSemanaNum] >= 6 then 1 else 0, Int64.Type),
    AddEsFeriado = Table.AddColumn(AddEsFinSemana, "EsFeriado", each if [NombreFeriado] <> null then 1 else 0, Int64.Type),
    AddEsDiaLaborable = Table.AddColumn(AddEsFeriado, "EsDiaLaborable", each if [DiaSemanaNum] <= 5 and [NombreFeriado] = null then 1 else 0, Int64.Type),
    AddTipoJornada = Table.AddColumn(AddEsDiaLaborable, "TipoJornada", each 
        if [NombreFeriado] <> null then "Feriado Oficial RD"
        else if [DiaSemanaNum] = 6 then "Sábado (Media Jornada / Libre)"
        else if [DiaSemanaNum] = 7 then "Domingo"
        else "Día Laborable", type text),
    ReemplazarNulos = Table.ReplaceValue(AddTipoJornada, null, "No Aplica", Replacer.ReplaceValue, {"NombreFeriado", "TipoFeriado"})
in
    ReemplazarNulos
