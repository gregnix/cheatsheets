# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_StringObj -- Cheat Sheet"
subtitle "manipulate Tcl values as strings"
sections {
    {title "Synopsis" type code content {
        {Tcl_Obj * Tcl_NewStringObj(bytes, length)}
        {Tcl_Obj * Tcl_NewUnicodeObj(unicode, numChars)}
        {void Tcl_SetStringObj(objPtr, bytes, length)}
        {void Tcl_SetUnicodeObj(objPtr, unicode, numChars)}
        {char * Tcl_GetStringFromObj(objPtr, lengthPtr)}
        {char * Tcl_GetString(objPtr)}
        {Tcl_UniChar * Tcl_GetUnicodeFromObj(objPtr, lengthPtr)}
        {Tcl_UniChar * Tcl_GetUnicode(objPtr)}
        {int Tcl_GetUniChar(objPtr, index)}
        {Tcl_Size Tcl_GetCharLength(objPtr)}
        {Tcl_Obj * Tcl_GetRange(objPtr, first, last)}
        {void Tcl_AppendToObj(objPtr, bytes, length)}
        {void Tcl_AppendUnicodeToObj(objPtr, unicode, numChars)}
        {void Tcl_AppendObjToObj(objPtr, appendObjPtr)}
        {void Tcl_AppendLimitedToObj(objPtr, bytes, length, limit, ellipsis)}
        {Tcl_Obj * Tcl_Format(interp, format, objc, objv)}
        {int Tcl_AppendFormatToObj(interp, objPtr, format, objc, objv)}
        {Tcl_Obj * Tcl_ObjPrintf(format, ...)}
        {void Tcl_AppendPrintfToObj(objPtr, format, ...)}
        {void Tcl_SetObjLength(objPtr, newLength)}
        {int Tcl_AttemptSetObjLength(objPtr, newLength)}
        {Tcl_Obj * Tcl_ConcatObj(objc, objv)}
        {int Tcl_IsEmpty(fIobjPtr)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (56x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_NewObj(3)}
        {Tcl_IncrRefCount(3)}
        {Tcl_DecrRefCount(3)}
        {format(n)}
        {sprintf(3)}
    }}
}
