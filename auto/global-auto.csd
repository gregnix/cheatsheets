# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "global -- Cheat Sheet"
subtitle "Access global variables"
sections {
    {title "Synopsis" type code content {
        {global ?varname? ...}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {namespace(n)}
        {upvar(n)}
        {variable(n)}
    }}
    {title "Example" type code content {
        {proc reset {} {
    global a::x
    set x 0
}}
        {}
        {proc accum {string} {
    global accumulator
    append accumulator $string n
}}
    }}
}
