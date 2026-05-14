# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "NRE -- Cheat Sheet"
subtitle "Non-Recursive (stackless) evaluation of Tcl scripts."
sections {
    {title "Synopsis" type code content {
        {Tcl_Command Tcl_NRCreateCommand(interp, cmdName, proc, nreProc, clientData, deleteProc)}
        {Tcl_Command Tcl_NRCreateCommand2(interp, cmdName, proc2, nreProc2, clientData, deleteProc)}
        {int Tcl_NRCallObjProc(interp, nreProc, clientData, objc, objv)}
        {int Tcl_NRCallObjProc2(interp, nreProc2, clientData, objc, objv)}
        {int Tcl_NREvalObj(interp, objPtr, flags)}
        {int Tcl_NREvalObjv(interp, objc, objv, flags)}
        {int Tcl_NRCmdSwap(interp, cmd, objc, objv, flags)}
        {int Tcl_NRExprObj(interp, objPtr, resultPtr)}
        {Tcl_NRAddCallback(interp, postProcPtr, data0, data1, data2, data3)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (43x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_CreateCommand(3)}
        {Tcl_CreateObjCommand(3)}
        {Tcl_EvalObjEx(3)}
        {Tcl_GetCommandFromObj(3)}
        {Tcl_ExprObj(3)}
    }}
}
