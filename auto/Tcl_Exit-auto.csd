# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_Exit -- Cheat Sheet"
subtitle "end the application or thread (and invoke exit handlers)"
sections {
    {title "Synopsis" type code content {
        {Tcl_Exit(status)}
        {Tcl_Finalize()}
        {Tcl_CreateExitHandler(proc, clientData)}
        {Tcl_DeleteExitHandler(proc, clientData)}
        {Tcl_ExitThread(status)}
        {Tcl_FinalizeThread()}
        {Tcl_CreateThreadExitHandler(proc, clientData)}
        {Tcl_DeleteThreadExitHandler(proc, clientData)}
        {Tcl_ExitProc * Tcl_SetExitProc(proc)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (11x in dieser Page)}
    }}
    {title "See also" type list content {
        {exit(n)}
    }}
}
