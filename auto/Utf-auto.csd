# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Utf -- Cheat Sheet"
subtitle "routines for manipulating TUTF-8 encoded byte sequences"
sections {
    {title "Synopsis" type code content {
        {Tcl_Size Tcl_UniCharToUtf(ch, buf)}
        {Tcl_Size Tcl_UtfToUniChar(src, chPtr)}
        {Tcl_Size Tcl_UtfToChar16(src, uPtr)}
        {Tcl_Size Tcl_UtfToWChar(src, wPtr)}
        {char * Tcl_UniCharToUtfDString(uniStr, numUniChars, dsPtr)}
        {char * Tcl_Char16ToUtfDString(utf16, numUtf16, dsPtr)}
        {char * Tcl_WCharToUtfDString(wcharStr, numWChars, dsPtr)}
        {Tcl_UniChar * Tcl_UtfToUniCharDString(src, numBytes, dsPtr)}
        {unsigned short * Tcl_UtfToChar16DString(src, numBytes, dsPtr)}
        {wchar_t * Tcl_UtfToWCharDString(src, numBytes, dsPtr)}
        {Tcl_Size Tcl_Char16Len(utf16)}
        {Tcl_Size Tcl_WCharLen(wcharStr)}
        {Tcl_Size Tcl_UniCharLen(uniStr)}
        {int Tcl_UtfNcmp(cs, ct, length)}
        {int Tcl_UtfNcasecmp(cs, ct, length)}
        {int Tcl_UtfCharComplete(src, numBytes)}
        {Tcl_Size Tcl_NumUtfChars(src, numBytes)}
        {const char * Tcl_UtfFindFirst(src, ch)}
        {const char * Tcl_UtfFindLast(src, ch)}
        {const char * Tcl_UtfNext(src)}
        {const char * Tcl_UtfPrev(src, start)}
        {int Tcl_UniCharAtIndex(src, index)}
        {const char * Tcl_UtfAtIndex(src, index)}
        {Tcl_Size Tcl_UtfBackslash(src, readPtr, dst)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (53x in dieser Page)}
    }}
}
