# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "ttk::notebook -- Cheat Sheet"
subtitle "Multi-paned container widget"
sections {
    {title "Synopsis" type code content {
        {ttk::notebook pathname ?options...?
.br
pathname add window ?options...?
pathname insert index window ?options...?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{pathname} {pathname identify element x y}}
        {{pathname} {pathname identify tab x y}}
        {{pathname} {pathname add window ?options...?}}
        {{pathname} {pathname forget tabid}}
        {{pathname} {pathname hide tabid}}
        {{pathname} {pathname identify component x y}}
        {{pathname} {pathname index tabid}}
        {{pathname} {pathname insert pos subwindow options...}}
        {{pathname} {pathname select ?tabid?}}
        {{pathname} {pathname tab tabid ?-option ?value ...}}
        {{pathname} {pathname tabs}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (31x in dieser Page)}
        {.optarg -- Optional Argument (2x in dieser Page)}
    }}
    {title "See also" type list content {
        {ttk::widget(n)}
        {grid(n)}
    }}
}
