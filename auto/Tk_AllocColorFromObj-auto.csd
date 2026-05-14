# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tk_AllocColorFromObj -- Cheat Sheet"
subtitle "maintain database of colors"
sections {
    {title "Synopsis" type code content {
        {XColor * Tk_AllocColorFromObj(interp, tkwin, objPtr)}
        {XColor * Tk_GetColor(interp, tkwin, name)}
        {XColor * Tk_GetColorFromObj(tkwin, objPtr)}
        {XColor * Tk_GetColorByValue(tkwin, prefPtr)}
        {const char * Tk_NameOfColor(colorPtr)}
        {GC Tk_GCForColor(colorPtr, drawable)}
        {Tk_FreeColorFromObj(tkwin, objPtr)}
        {Tk_FreeColor(colorPtr)}
    }}
    {title "Subcommands" type table mono 1 content {
        {{colorname} {colorname}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (16x in dieser Page)}
    }}
}
