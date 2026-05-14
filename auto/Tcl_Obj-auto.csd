# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_Obj -- Cheat Sheet"
subtitle "manipulate Tcl values"
sections {
    {title "Synopsis" type code content {
        {Tcl_Obj * Tcl_NewObj()}
        {Tcl_Obj * Tcl_DuplicateObj(objPtr)}
        {Tcl_IncrRefCount(objPtr)}
        {Tcl_DecrRefCount(objPtr)}
        {Tcl_BounceRefCount(objPtr)}
        {int Tcl_IsShared(objPtr)}
        {Tcl_InvalidateStringRep(objPtr)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (6x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_ConvertToType(3)}
        {Tcl_GetIntFromObj(3)}
        {Tcl_ListObjAppendElement(3)}
        {Tcl_ListObjIndex(3)}
        {Tcl_ListObjReplace(3)}
        {Tcl_RegisterObjType(3)}
    }}
}
