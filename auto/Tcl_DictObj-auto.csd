# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_DictObj -- Cheat Sheet"
subtitle "manipulate Tcl values as dictionaries"
sections {
    {title "Synopsis" type code content {
        {Tcl_Obj * Tcl_NewDictObj()}
        {int Tcl_DictObjGet(interp, dictPtr, keyPtr, valuePtrPtr)}
        {int Tcl_DictObjPut(interp, dictPtr, keyPtr, valuePtr)}
        {int Tcl_DictObjRemove(interp, dictPtr, keyPtr)}
        {int Tcl_DictObjSize(interp, dictPtr, sizePtr)}
        {int Tcl_DictObjFirst(interp, dictPtr, searchPtr, keyPtrPtr, valuePtrPtr, donePtr)}
        {Tcl_DictObjNext(searchPtr, keyPtrPtr, valuePtrPtr, donePtr)}
        {Tcl_DictObjDone(searchPtr)}
        {int Tcl_DictObjPutKeyList(interp, dictPtr, keyc, keyv, valuePtr)}
        {int Tcl_DictObjRemoveKeyList(interp, dictPtr, keyc, keyv)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (34x in dieser Page)}
    }}
}
