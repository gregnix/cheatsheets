# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_IntObj -- Cheat Sheet"
subtitle "manipulate Tcl values as integers"
sections {
    {title "Synopsis" type code content {
        {Tcl_Obj * Tcl_NewIntObj(intValue)}
        {Tcl_Obj * Tcl_NewLongObj(longValue)}
        {Tcl_Obj * Tcl_NewWideIntObj(wideValue)}
        {Tcl_Obj * Tcl_NewWideUIntObj(uwideValue)}
        {Tcl_SetIntObj(objPtr, intValue)}
        {Tcl_SetLongObj(objPtr, longValue)}
        {Tcl_SetWideIntObj(objPtr, wideValue)}
        {Tcl_SetWideUIntObj(objPtr, uwideValue)}
        {int Tcl_GetIntFromObj(interp, objPtr, intPtr)}
        {int Tcl_GetIntForIndex(interp, objPtr, endValue, indexPtr)}
        {int Tcl_GetLongFromObj(interp, objPtr, longPtr)}
        {int Tcl_GetWideIntFromObj(interp, objPtr, widePtr)}
        {int Tcl_GetWideUIntFromObj(interp, objPtr, uwidePtr)}
        {int Tcl_GetSizeIntFromObj(interp, objPtr, sizePtr)}
        {Tcl_Obj * Tcl_NewBignumObj(bigValue)}
        {Tcl_SetBignumObj(objPtr, bigValue)}
        {int Tcl_GetBignumFromObj(interp, objPtr, bigValue)}
        {int Tcl_TakeBignumFromObj(interp, objPtr, bigValue)}
        {int Tcl_InitBignumFromDouble(interp, doubleValue, bigValue)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (43x in dieser Page)}
    }}
}
