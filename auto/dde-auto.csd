# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "dde -- Cheat Sheet"
subtitle "Execute a Dynamic Data Exchange command"
sections {
    {title "Synopsis" type code content {
        {package require dde 1.4
dde servername ?-force? ?-handler proc? ?-\|-? ?topic?
dde execute ?-async? ?-binary? service topic data
dde poke ?-binary? service topic item data
dde request ?-binary? service topic item
dde services service topic
dde eval ?-async? topic cmd ?arg arg ...?}
    }}
    {title "See also" type list content {
        {tk(n)}
        {winfo(n)}
        {send(n)}
    }}
}
