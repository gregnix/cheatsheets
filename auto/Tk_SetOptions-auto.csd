# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tk_SetOptions -- Cheat Sheet"
subtitle "process configuration options"
sections {
    {title "Synopsis" type code content {
        {Tk_OptionTable Tk_CreateOptionTable(interp, templatePtr)}
        {Tk_DeleteOptionTable(optionTable)}
        {int Tk_InitOptions(interp, recordPtr, optionTable, tkwin)}
        {int Tk_SetOptions(interp, recordPtr, optionTable, objc, objv, tkwin, savePtr, maskPtr)}
        {Tk_FreeSavedOptions(savedPtr)}
        {Tk_RestoreSavedOptions(savedPtr)}
        {Tcl_Obj * Tk_GetOptionValue(interp, recordPtr, optionTable, namePtr, tkwin)}
        {Tcl_Obj * Tk_GetOptionInfo(interp, recordPtr, optionTable, namePtr, tkwin)}
        {Tk_FreeConfigOptions(recordPtr, optionTable, tkwin)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (30x in dieser Page)}
    }}
}
