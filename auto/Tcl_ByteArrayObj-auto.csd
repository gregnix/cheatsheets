# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_ByteArrayObj -- Cheat Sheet"
subtitle "manipulate a Tcl value as an array of bytes"
sections {
    {title "Synopsis" type code content {
        {Tcl_Obj * Tcl_NewByteArrayObj(bytes, numBytes)}
        {Tcl_SetByteArrayObj(objPtr, bytes, numBytes)}
        {unsigned char * Tcl_GetBytesFromObj(interp, objPtr, numBytesPtr)}
        {unsigned char * Tcl_GetByteArrayFromObj(objPtr, numBytesPtr)}
        {unsigned char * Tcl_SetByteArrayLength(objPtr, numBytes)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (12x in dieser Page)}
    }}
}
