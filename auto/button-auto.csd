# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "button -- Cheat Sheet"
subtitle "Create and manipulate 'button' action widgets"
sections {
    {title "Synopsis" type code content {
        {button pathName ?options?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{cget} {pathName cget option}}
        {{configure} {pathName configure ?option? ?value option value ...?}}
        {{flash} {pathName flash}}
        {{invoke} {pathName invoke}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (6x in dieser Page)}
        {.optarg -- Optional Argument (2x in dieser Page)}
    }}
    {title "See also" type list content {
        {ttk::button(n)}
    }}
    {title "Example" type code content {
        {button .b -text "Hello, World!" -command exit
pack .b}
        {}
        {button .b1 -text Hello -underline 0
button .b2 -text World -underline 0
bind . <Key-h> {.b1 flash; .b1 invoke}
bind . <Key-w> {.b2 flash; .b2 invoke}
pack .b1 .b2}
    }}
}
