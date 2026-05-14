# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_ObjType -- Cheat Sheet"
subtitle "manipulate Tcl value types"
sections {
    {title "Synopsis" type code content {
        {Tcl_RegisterObjType(typePtr)}
        {const Tcl_ObjType * Tcl_GetObjType(typeName)}
        {int Tcl_AppendAllObjTypes(interp, objPtr)}
        {int Tcl_ConvertToType(interp, objPtr, typePtr)}
        {void Tcl_FreeInternalRep(objPtr)}
        {char * Tcl_InitStringRep(objPtr, bytes, numBytes)}
        {int Tcl_HasStringRep(objPtr)}
        {void Tcl_StoreInternalRep(objPtr, typePtr, irPtr)}
        {Tcl_ObjInternalRep * Tcl_FetchInternalRep(objPtr, typePtr)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (17x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_NewObj(3)}
        {Tcl_DecrRefCount(3)}
        {Tcl_IncrRefCount(3)}
        {Tcl_BounceRefCount(3)}
    }}
}
