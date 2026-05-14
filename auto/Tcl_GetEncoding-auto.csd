# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_GetEncoding -- Cheat Sheet"
subtitle "procedures for creating and using encodings"
sections {
    {title "Synopsis" type code content {
        {Tcl_Encoding Tcl_GetEncoding(interp, name)}
        {Tcl_FreeEncoding(encoding)}
        {int Tcl_GetEncodingFromObj(interp, objPtr, encodingPtr)}
        {char * Tcl_ExternalToUtfDString(encoding, src, srcLen, dstPtr)}
        {int Tcl_ExternalToUtfDStringEx(interp, encoding, src, srcLen, flags, dstPtr, errorIdxPtr)}
        {char * Tcl_UtfToExternalDString(encoding, src, srcLen, dstPtr)}
        {int Tcl_UtfToExternalDStringEx(interp, encoding, src, srcLen, flags, dstPtr, errorIdxPtr)}
        {int Tcl_ExternalToUtfEx(interp, encoding, src, srcLen, flags, statePtr, dst, dstLen, srcReadPtr, dstWrotePtr, dstCharsPtr)}
        {int Tcl_ExternalToUtf(interp, encoding, src, srcLen, flags, statePtr, dst, dstLen, srcReadIntPtr, dstWroteIntPtr, dstCharsIntPtr)}
        {int Tcl_UtfToExternalEx(interp, encoding, src, srcLen, flags, statePtr, dst, dstLen, srcReadPtr, dstWrotePtr, dstCharsPtr)}
        {int Tcl_UtfToExternal(interp, encoding, src, srcLen, flags, statePtr, dst, dstLen, srcReadIntPtr, dstWroteIntPtr, dstCharsIntPtr)}
        {const char * Tcl_GetEncodingName(encoding)}
        {Tcl_Size Tcl_GetEncodingNulLength(encoding)}
        {int Tcl_SetSystemEncoding(interp, name)}
        {const char * Tcl_GetEncodingNameFromEnvironment(bufPtr)}
        {const char * Tcl_GetEncodingNameForUser(bufPtr)}
        {Tcl_GetEncodingNames(interp)}
        {Tcl_Encoding Tcl_CreateEncoding(typePtr)}
        {Tcl_Obj * Tcl_GetEncodingSearchPath()}
        {int Tcl_SetEncodingSearchPath(searchPath)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (81x in dieser Page)}
    }}
    {title "See also" type list content {
        {encoding(n)}
    }}
}
