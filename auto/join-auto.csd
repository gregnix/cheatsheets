# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "join -- Cheat Sheet"
subtitle "Create a string by joining together list elements"
sections {
    {title "Synopsis" type code content {
        {join list ?joinString?}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (1x in dieser Page)}
        {.optarg -- Optional Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {list(n)}
        {lappend(n)}
        {split(n)}
    }}
    {title "Example" type code content {
        {set data {1 2 3 4 5}
join $data ", "
     → 1, 2, 3, 4, 5}
        {}
        {set data {1 {2 3} 4 {5 {6 7} 8}}
join $data
     → 1 2 3 4 5 {6 7} 8}
    }}
}
