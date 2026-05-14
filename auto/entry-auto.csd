# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "entry -- Cheat Sheet"
subtitle "Create and manipulate 'entry' one-line text entry widgets"
sections {
    {title "Synopsis" type code content {
        {entry pathName ?options?}
    }}
    {title "Subcommands (1/2)" type table mono 1 content {
        {{number} {number}}
        {{anchor} {anchor}}
        {{end} {end}}
        {{insert} {insert}}
        {{scan} {pathName scan mark x}}
        {{scan} {pathName scan dragto x}}
        {{selection} {pathName selection adjust index}}
        {{selection} {pathName selection clear}}
        {{selection} {pathName selection from index}}
        {{selection} {pathName selection present}}
        {{selection} {pathName selection range start end}}
        {{selection} {pathName selection to index}}
        {{xview} {pathName xview}}
        {{xview} {pathName xview index}}
        {{xview} {pathName xview moveto fraction}}
        {{xview} {pathName xview scroll number what}}
        {{bbox} {pathName bbox index}}
        {{cget} {pathName cget option}}
        {{configure} {pathName configure ?option? ?value option value ...?}}
        {{delete} {pathName delete first ?last?}}
        {{get} {pathName get}}
        {{icursor} {pathName icursor index}}
        {{index} {pathName index index}}
        {{insert} {pathName insert index string}}
        {{scan} {pathName scan option args}}
    }}
    {title "Subcommands (2/2)" type table mono 1 content {
        {{selection} {pathName selection option arg}}
        {{validate} {pathName validate}}
        {{xview} {pathName xview args}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (38x in dieser Page)}
        {.optarg -- Optional Argument (3x in dieser Page)}
    }}
    {title "See also" type list content {
        {ttk::entry(n)}
    }}
}
