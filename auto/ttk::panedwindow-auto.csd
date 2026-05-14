# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "ttk::panedwindow -- Cheat Sheet"
subtitle "Multi-pane container window"
sections {
    {title "Synopsis" type code content {
        {ttk::panedwindow pathname ?options?
.br
pathname add window ?options...?
pathname insert index window ?options...?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{pathname} {pathname identify element x y}}
        {{pathname} {pathname identify sash x y}}
        {{pathname} {pathname add subwindow options...}}
        {{pathname} {pathname forget pane}}
        {{pathname} {pathname identify component x y}}
        {{pathname} {pathname insert pos subwindow options...}}
        {{pathname} {pathname pane pane -option ?value ?-option value...}}
        {{pathname} {pathname panes}}
        {{pathname} {pathname sashpos index ?newpos?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (30x in dieser Page)}
        {.optarg -- Optional Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {ttk::widget(n)}
        {ttk::notebook(n)}
        {panedwindow(n)}
    }}
}
