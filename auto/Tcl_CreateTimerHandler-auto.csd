# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_CreateTimerHandler -- Cheat Sheet"
subtitle "call a procedure at a given time"
sections {
    {title "Synopsis" type code content {
        {Tcl_TimerToken Tcl_CreateTimerHandler(milliseconds, proc, clientData)}
        {Tcl_TimerToken Tcl_CreateTimerHandlerMicroSeconds(microseconds, proc, clientData)}
        {Tcl_DeleteTimerHandler(token)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (7x in dieser Page)}
    }}
    {title "See also" type list content {
        {after(n)}
        {Tcl_CreateFileHandler(3)}
        {Tcl_DoWhenIdle(3)}
    }}
}
