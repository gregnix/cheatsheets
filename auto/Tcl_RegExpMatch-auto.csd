# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_RegExpMatch -- Cheat Sheet"
subtitle "Pattern matching with regular expressions"
sections {
    {title "Synopsis" type code content {
        {int Tcl_RegExpMatchObj(interp, textObj, patObj)}
        {int Tcl_RegExpMatch(interp, text, pattern)}
        {Tcl_RegExpCompile(interp, pattern)}
        {int Tcl_RegExpExec(interp, regexp, text, start)}
        {Tcl_RegExpRange(regexp, index, startPtr, endPtr)}
        {Tcl_RegExp Tcl_GetRegExpFromObj(interp, patObj, cflags)}
        {int Tcl_RegExpExecObj(interp, regexp, textObj, offset, nmatches, eflags)}
        {Tcl_RegExpGetInfo(regexp, infoPtr)}
    }}
    {title "Subcommands" type table mono 1 content {
        {{TCL_REG_ADVANCED} {TCL_REG_ADVANCED}}
        {{TCL_REG_EXTENDED} {TCL_REG_EXTENDED}}
        {{TCL_REG_BASIC} {TCL_REG_BASIC}}
        {{TCL_REG_EXPANDED} {TCL_REG_EXPANDED}}
        {{TCL_REG_QUOTE} {TCL_REG_QUOTE}}
        {{TCL_REG_NOCASE} {TCL_REG_NOCASE}}
        {{TCL_REG_NEWLINE} {TCL_REG_NEWLINE}}
        {{TCL_REG_NLSTOP} {TCL_REG_NLSTOP}}
        {{TCL_REG_NLANCH} {TCL_REG_NLANCH}}
        {{TCL_REG_NOSUB} {TCL_REG_NOSUB}}
        {{TCL_REG_CANMATCH} {TCL_REG_CANMATCH}}
        {{TCL_REG_NOTBOL} {TCL_REG_NOTBOL}}
        {{TCL_REG_NOTEOL} {TCL_REG_NOTEOL}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (27x in dieser Page)}
    }}
    {title "See also" type list content {
        {re_syntax(n)}
    }}
}
