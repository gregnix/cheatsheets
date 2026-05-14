# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_Cancel -- Cheat Sheet"
subtitle "cancel Tcl scripts"
sections {
    {title "Synopsis" type code content {
        {int Tcl_CancelEval(interp, resultObjPtr, clientData, flags)}
        {int Tcl_Canceled(interp, flags)}
    }}
    {title "Subcommands" type table mono 1 content {
        {{TCL_CANCEL_UNWIND} {TCL_CANCEL_UNWIND}}
        {{TCL_LEAVE_ERR_MSG} {TCL_LEAVE_ERR_MSG}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (6x in dieser Page)}
    }}
    {title "See also" type list content {
        {interp(n)}
        {Tcl_Eval(3)}
    }}
}
