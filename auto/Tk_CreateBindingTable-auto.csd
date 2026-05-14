# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tk_CreateBindingTable -- Cheat Sheet"
subtitle "invoke scripts in response to X events"
sections {
    {title "Synopsis" type code content {
        {Tk_BindingTable Tk_CreateBindingTable(interp)}
        {Tk_DeleteBindingTable(bindingTable)}
        {unsigned long Tk_CreateBinding(interp, bindingTable, object, eventString, script, append)}
        {int Tk_DeleteBinding(interp, bindingTable, object, eventString)}
        {const char * Tk_GetBinding(interp, bindingTable, object, eventString)}
        {Tk_GetAllBindings(interp, bindingTable, object)}
        {Tk_DeleteAllBindings(bindingTable, object)}
        {Tk_BindEvent(bindingTable, eventPtr, tkwin, numObjects, objectPtr)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (26x in dieser Page)}
    }}
}
