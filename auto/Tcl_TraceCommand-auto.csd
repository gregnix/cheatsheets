# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_TraceCommand -- Cheat Sheet"
subtitle "monitor renames and deletes of a command"
sections {
    {title "Synopsis" type code content {
        {void * Tcl_CommandTraceInfo(interp, cmdName, flags, proc, prevClientData)}
        {int Tcl_TraceCommand(interp, cmdName, flags, proc, clientData)}
        {Tcl_UntraceCommand(interp, cmdName, flags, proc, clientData)}
    }}
    {title "Subcommands" type table mono 1 content {
        {{TCL_TRACE_RENAME} {TCL_TRACE_RENAME}}
        {{TCL_TRACE_DELETE} {TCL_TRACE_DELETE}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (15x in dieser Page)}
    }}
}
