# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_ParseCommand -- Cheat Sheet"
subtitle "parse Tcl scripts and expressions"
sections {
    {title "Synopsis" type code content {
        {int Tcl_ParseCommand(interp, start, numBytes, nested, parsePtr)}
        {int Tcl_ParseExpr(interp, start, numBytes, parsePtr)}
        {int Tcl_ParseBraces(interp, start, numBytes, parsePtr, append, termPtr)}
        {int Tcl_ParseQuotedString(interp, start, numBytes, parsePtr, append, termPtr)}
        {int Tcl_ParseVarName(interp, start, numBytes, parsePtr, append)}
        {const char * Tcl_ParseVar(interp, start, termPtr)}
        {Tcl_FreeParse(usedParsePtr)}
        {int Tcl_EvalTokensStandard(interp, tokenPtr, numTokens)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (33x in dieser Page)}
    }}
}
