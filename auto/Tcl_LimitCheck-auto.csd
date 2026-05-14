# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_LimitCheck -- Cheat Sheet"
subtitle "manage and check resource limits on interpreters"
sections {
    {title "Synopsis" type code content {
        {int Tcl_LimitCheck(interp)}
        {int Tcl_LimitReady(interp)}
        {int Tcl_LimitExceeded(interp)}
        {int Tcl_LimitTypeExceeded(interp, type)}
        {int Tcl_LimitTypeEnabled(interp, type)}
        {Tcl_LimitTypeSet(interp, type)}
        {Tcl_LimitTypeReset(interp, type)}
        {Tcl_Size Tcl_LimitGetCommands(interp)}
        {Tcl_LimitSetCommands(interp, commandLimit)}
        {Tcl_LimitGetTime(interp, timeLimitPtr)}
        {Tcl_LimitSetTime(interp, timeLimitPtr)}
        {int Tcl_LimitGetGranularity(interp, type)}
        {Tcl_LimitSetGranularity(interp, type, granularity)}
        {Tcl_LimitAddHandler(interp, type, handlerProc, clientData, deleteProc)}
        {Tcl_LimitRemoveHandler(interp, type, handlerProc, clientData)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (32x in dieser Page)}
    }}
}
