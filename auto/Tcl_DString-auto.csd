# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_DString -- Cheat Sheet"
subtitle "manipulate dynamic strings"
sections {
    {title "Synopsis" type code content {
        {Tcl_DStringInit(dsPtr)}
        {char * Tcl_DStringAppend(dsPtr, bytes, length)}
        {char * Tcl_DStringAppendElement(dsPtr, element)}
        {Tcl_DStringStartSublist(dsPtr)}
        {Tcl_DStringEndSublist(dsPtr)}
        {Tcl_Size Tcl_DStringLength(dsPtr)}
        {char * Tcl_DStringValue(dsPtr)}
        {Tcl_DStringSetLength(dsPtr, newLength)}
        {Tcl_DStringFree(dsPtr)}
        {Tcl_DStringResult(interp, dsPtr)}
        {Tcl_DStringGetResult(interp, dsPtr)}
        {Tcl_Obj * Tcl_DStringToObj(dsPtr)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (18x in dieser Page)}
    }}
}
