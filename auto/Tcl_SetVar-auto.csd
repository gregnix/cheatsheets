# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_SetVar -- Cheat Sheet"
subtitle "manipulate Tcl variables"
sections {
    {title "Synopsis" type code content {
        {Tcl_Obj * Tcl_SetVar2Ex(interp, name1, name2, newValuePtr, flags)}
        {const char * Tcl_SetVar(interp, varName, newValue, flags)}
        {const char * Tcl_SetVar2(interp, name1, name2, newValue, flags)}
        {Tcl_Obj * Tcl_ObjSetVar2(interp, part1Ptr, part2Ptr, newValuePtr, flags)}
        {Tcl_Obj * Tcl_GetVar2Ex(interp, name1, name2, flags)}
        {const char * Tcl_GetVar(interp, varName, flags)}
        {const char * Tcl_GetVar2(interp, name1, name2, flags)}
        {Tcl_Obj * Tcl_ObjGetVar2(interp, part1Ptr, part2Ptr, flags)}
        {int Tcl_UnsetVar(interp, varName, flags)}
        {int Tcl_UnsetVar2(interp, name1, name2, flags)}
    }}
    {title "Subcommands" type table mono 1 content {
        {{TCL_GLOBAL_ONLY} {TCL_GLOBAL_ONLY}}
        {{TCL_NAMESPACE_ONLY} {TCL_NAMESPACE_ONLY}}
        {{TCL_LEAVE_ERR_MSG} {TCL_LEAVE_ERR_MSG}}
        {{TCL_APPEND_VALUE} {TCL_APPEND_VALUE}}
        {{TCL_LIST_ELEMENT} {TCL_LIST_ELEMENT}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (41x in dieser Page)}
    }}
}
