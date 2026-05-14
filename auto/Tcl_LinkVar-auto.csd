# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_LinkVar -- Cheat Sheet"
subtitle "link Tcl variable to C variable"
sections {
    {title "Synopsis" type code content {
        {int Tcl_LinkVar(interp, varName, addr, type)}
        {int Tcl_LinkArray(interp, varName, addr, type, size)}
        {Tcl_UnlinkVar(interp, varName)}
        {Tcl_UpdateLinkedVar(interp, varName)}
    }}
    {title "Subcommands" type table mono 1 content {
        {{TCL_LINK_INT} {TCL_LINK_INT}}
        {{TCL_LINK_UINT} {TCL_LINK_UINT}}
        {{TCL_LINK_CHAR} {TCL_LINK_CHAR}}
        {{TCL_LINK_CHARS} {TCL_LINK_CHARS}}
        {{TCL_LINK_UCHAR} {TCL_LINK_UCHAR}}
        {{TCL_LINK_BINARY} {TCL_LINK_BINARY}}
        {{TCL_LINK_SHORT} {TCL_LINK_SHORT}}
        {{TCL_LINK_USHORT} {TCL_LINK_USHORT}}
        {{TCL_LINK_LONG} {TCL_LINK_LONG}}
        {{TCL_LINK_ULONG} {TCL_LINK_ULONG}}
        {{TCL_LINK_DOUBLE} {TCL_LINK_DOUBLE}}
        {{TCL_LINK_FLOAT} {TCL_LINK_FLOAT}}
        {{TCL_LINK_WIDE_INT} {TCL_LINK_WIDE_INT}}
        {{TCL_LINK_WIDE_UINT} {TCL_LINK_WIDE_UINT}}
        {{TCL_LINK_BOOLEAN} {TCL_LINK_BOOLEAN}}
        {{TCL_LINK_STRING} {TCL_LINK_STRING}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (13x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_TraceVar(3)}
    }}
}
