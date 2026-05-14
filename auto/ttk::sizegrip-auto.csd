# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "ttk::sizegrip -- Cheat Sheet"
subtitle "Bottom-right corner resize widget"
sections {
    {title "Synopsis" type code content {
        {ttk::sizegrip pathName ?options?}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (1x in dieser Page)}
        {.optarg -- Optional Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {ttk::widget(n)}
    }}
    {title "Example" type code content {
        {pack [ttk::frame $top.statusbar] -side bottom -fill x
pack [ttk::sizegrip $top.statusbar.grip] -side right -anchor se}
        {}
        {grid [ttk::sizegrip $top.statusbar.grip] 
    -row $lastRow -column $lastColumn -sticky se
# ... optional: add vertical scrollbar in $lastColumn,
# ... optional: add horizontal scrollbar in $lastRow}
    }}
}
