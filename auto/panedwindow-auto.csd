# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "panedwindow -- Cheat Sheet"
subtitle "Create and manipulate 'panedwindow' split container widgets"
sections {
    {title "Synopsis" type code content {
        {panedwindow pathName ?options?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{always} {always}}
        {{first} {first}}
        {{last} {last}}
        {{middle} {middle}}
        {{never} {never}}
        {{proxy} {pathName proxy coord}}
        {{proxy} {pathName proxy forget}}
        {{proxy} {pathName proxy place x y}}
        {{sash} {pathName sash coord index}}
        {{sash} {pathName sash dragto index x y}}
        {{sash} {pathName sash mark index x y}}
        {{sash} {pathName sash place index x y}}
        {{add} {pathName add window ?window ...? ?option value ...?}}
        {{cget} {pathName cget option}}
        {{configure} {pathName configure ?option? ?value option value ...?}}
        {{forget} {pathName forget window ?window ...?}}
        {{identify} {pathName identify x y}}
        {{panecget} {pathName panecget window option}}
        {{paneconfigure} {pathName paneconfigure window ?option? ?value option value ...?}}
        {{panes} {pathName panes}}
        {{proxy} {pathName proxy ?args?}}
        {{sash} {pathName sash ?args?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (43x in dieser Page)}
        {.optarg -- Optional Argument (5x in dieser Page)}
    }}
    {title "See also" type list content {
        {ttk::panedwindow(n)}
    }}
}
