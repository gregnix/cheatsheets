# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_ListObj -- Cheat Sheet"
subtitle "manipulate Tcl values as lists"
sections {
    {title "Synopsis" type code content {
        {int Tcl_ListObjAppendList(interp, listPtr, elemListPtr)}
        {int Tcl_ListObjAppendElement(interp, listPtr, objPtr)}
        {Tcl_Obj * Tcl_NewListObj(objc, objv)}
        {Tcl_SetListObj(objPtr, objc, objv)}
        {int Tcl_ListObjGetElements(interp, listPtr, objcPtr, objvPtr)}
        {int Tcl_ListObjLength(interp, listPtr, lengthPtr)}
        {int Tcl_ListObjIndex(interp, listPtr, index, objPtrPtr)}
        {int Tcl_ListObjReplace(interp, listPtr, first, count, objc, objv)}
        {int Tcl_ListObjRange(interp, listPtr, first, last, objPtrPtr)}
        {int Tcl_ListObjRepeat(interp, count, objc, objv, objPtrPtr)}
        {int Tcl_ListObjReverse(interp, listPtr, objPtrPtr)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (41x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_NewObj(3)}
        {Tcl_DecrRefCount(3)}
        {Tcl_IncrRefCount(3)}
        {Tcl_GetObjResult(3)}
    }}
}
