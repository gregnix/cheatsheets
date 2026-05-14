# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "TclZlib -- Cheat Sheet"
subtitle "compression and decompression functions"
sections {
    {title "Synopsis" type code content {
        {int Tcl_ZlibDeflate(interp, format, dataObj, level, dictObj)}
        {int Tcl_ZlibInflate(interp, format, dataObj, bufferSize, dictObj)}
        {unsigned Tcl_ZlibCRC32(initValue, bytes, length)}
        {unsigned Tcl_ZlibAdler32(initValue, bytes, length)}
        {int Tcl_ZlibStreamInit(interp, mode, format, level, dictObj, zshandlePtr)}
        {Tcl_Obj * Tcl_ZlibStreamGetCommandName(zshandle)}
        {int Tcl_ZlibStreamEof(zshandle)}
        {int Tcl_ZlibStreamClose(zshandle)}
        {int Tcl_ZlibStreamReset(zshandle)}
        {int Tcl_ZlibStreamChecksum(zshandle)}
        {int Tcl_ZlibStreamPut(zshandle, dataObj, flush)}
        {int Tcl_ZlibStreamGet(zshandle, dataObj, count)}
        {Tcl_ZlibStreamSetCompressionDictionary(zshandle, compDict)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (35x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_NewByteArrayObj(3)}
        {zlib(n)}
    }}
}
