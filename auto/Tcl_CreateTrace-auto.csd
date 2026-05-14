# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_CreateTrace -- Cheat Sheet"
subtitle "arrange for command execution to be traced"
sections {
    {title "Synopsis" type code content {
        {Tcl_Trace Tcl_CreateTrace(interp, level, proc, clientData)}
        {Tcl_Trace Tcl_CreateObjTrace(interp, level, flags, objProc, clientData, deleteProc)}
        {Tcl_Trace Tcl_CreateObjTrace2(interp, level, flags, objProc2, clientData, deleteProc)}
        {Tcl_DeleteTrace(interp, trace)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (18x in dieser Page)}
    }}
    {title "See also" type list content {
        {trace(n)}
    }}
}
