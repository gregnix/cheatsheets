# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_CreateObjCommand -- Cheat Sheet"
subtitle "implement new commands in C"
sections {
    {title "Synopsis" type code content {
        {Tcl_Command Tcl_CreateObjCommand(interp, cmdName, proc, clientData, deleteProc)}
        {Tcl_Command Tcl_CreateObjCommand2(interp, cmdName, proc2, clientData, deleteProc)}
        {int Tcl_DeleteCommand(interp, cmdName)}
        {int Tcl_DeleteCommandFromToken(interp, token)}
        {int Tcl_GetCommandInfo(interp, cmdName, infoPtr)}
        {int Tcl_SetCommandInfo(interp, cmdName, infoPtr)}
        {int Tcl_GetCommandInfoFromToken(token, infoPtr)}
        {int Tcl_SetCommandInfoFromToken(token, infoPtr)}
        {const char * Tcl_GetCommandName(interp, token)}
        {Tcl_GetCommandFullName(interp, token, objPtr)}
        {Tcl_Command Tcl_GetCommandFromObj(interp, objPtr)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (31x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_CreateCommand(3)}
        {Tcl_ResetResult(3)}
        {Tcl_SetObjResult(3)}
    }}
}
