# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_Main -- Cheat Sheet"
subtitle "main program, startup script, and event loop definition for Tcl-based applications"
sections {
    {title "Synopsis" type code content {
        {Tcl_Main(argc, argv, appInitProc)}
        {Tcl_MainEx(argc, charargv, appInitProc, interp)}
        {Tcl_MainExW(argc, wideargv, appInitProc, interp)}
        {Tcl_SetStartupScript(path, encoding)}
        {Tcl_Obj * Tcl_GetStartupScript(encodingPtr)}
        {Tcl_SetMainLoop(mainLoopProc)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (15x in dieser Page)}
    }}
    {title "See also" type list content {
        {tclsh(1)}
        {Tcl_GetStdChannel(3)}
        {Tcl_StandardChannels(3)}
        {Tcl_AppInit(3)}
        {exit(n)}
        {encoding(n)}
    }}
}
