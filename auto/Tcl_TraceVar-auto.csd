# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_TraceVar -- Cheat Sheet"
subtitle "monitor accesses to a variable"
sections {
    {title "Synopsis" type code content {
        {int Tcl_TraceVar(interp, varName, flags, proc, clientData)}
        {int Tcl_TraceVar2(interp, name1, name2, flags, proc, clientData)}
        {Tcl_UntraceVar(interp, varName, flags, proc, clientData)}
        {Tcl_UntraceVar2(interp, name1, name2, flags, proc, clientData)}
        {void * Tcl_VarTraceInfo(interp, varName, flags, proc, prevClientData)}
        {void * Tcl_VarTraceInfo2(interp, name1, name2, flags, proc, prevClientData)}
    }}
    {title "Subcommands" type table mono 1 content {
        {{TCL_GLOBAL_ONLY} {TCL_GLOBAL_ONLY}}
        {{TCL_NAMESPACE_ONLY} {TCL_NAMESPACE_ONLY}}
        {{TCL_TRACE_READS} {TCL_TRACE_READS}}
        {{TCL_TRACE_WRITES} {TCL_TRACE_WRITES}}
        {{TCL_TRACE_UNSETS} {TCL_TRACE_UNSETS}}
        {{TCL_TRACE_ARRAY} {TCL_TRACE_ARRAY}}
        {{TCL_TRACE_RESULT_DYN...} {TCL_TRACE_RESULT_DYNAMIC}}
        {{TCL_TRACE_RESULT_OBJ...} {TCL_TRACE_RESULT_OBJECT}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (33x in dieser Page)}
    }}
    {title "See also" type list content {
        {trace(n)}
    }}
}
