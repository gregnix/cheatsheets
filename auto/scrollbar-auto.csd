# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "scrollbar -- Cheat Sheet"
subtitle "Create and manipulate 'scrollbar' scrolling control and indicator widgets"
sections {
    {title "Synopsis" type code content {
        {scrollbar pathName ?options?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{activate} {pathName activate ?element?}}
        {{cget} {pathName cget option}}
        {{configure} {pathName configure ?option? ?value option value ...?}}
        {{delta} {pathName delta deltaX deltaY}}
        {{fraction} {pathName fraction x y}}
        {{get} {pathName get}}
        {{identify} {pathName identify x y}}
        {{set} {pathName set first last}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (14x in dieser Page)}
        {.optarg -- Optional Argument (3x in dieser Page)}
    }}
    {title "See also" type list content {
        {ttk::scrollbar(n)}
    }}
}
