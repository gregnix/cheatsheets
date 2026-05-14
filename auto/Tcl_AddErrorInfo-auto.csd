# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_AddErrorInfo -- Cheat Sheet"
subtitle "retrieve or record information about errors and other return options"
sections {
    {title "Synopsis" type code content {
        {Tcl_Obj * Tcl_GetReturnOptions(interp, code)}
        {int Tcl_SetReturnOptions(interp, options)}
        {Tcl_AddErrorInfo(interp, message)}
        {Tcl_AppendObjToErrorInfo(interp, objPtr)}
        {Tcl_AddObjErrorInfo(interp, message, length)}
        {Tcl_SetObjErrorCode(interp, errorObjPtr)}
        {int Tcl_GetErrorLine(interp)}
        {Tcl_SetErrorLine(interp, lineNum)}
        {const char * Tcl_PosixError(interp)}
        {Tcl_LogCommandInfo(interp, script, command, commandLength)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (21x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_DecrRefCount(3)}
        {Tcl_IncrRefCount(3)}
        {Tcl_Interp(3)}
        {Tcl_ResetResult(3)}
        {Tcl_SetErrno(3)}
        {errorCode(n)}
        {errorInfo(n)}
    }}
}
