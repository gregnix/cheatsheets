# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "event -- Cheat Sheet"
subtitle "Miscellaneous event facilities: define virtual events and generate events"
sections {
    {title "Synopsis" type code content {
        {event option ?arg? ...}
    }}
    {title "Subcommands" type table mono 1 content {
        {{add} {event add <<virtual>> sequence ?sequence ...?}}
        {{delete} {event delete <<virtual>> ?sequence sequence ...?}}
        {{generate} {event generate window event ?option value option value ...?}}
        {{info} {event info ?<<virtual>>?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (16x in dieser Page)}
        {.optarg -- Optional Argument (1x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {bind(n)}
    }}
    {title "Example" type code content {
        {event add <<Paste>> <Control-y>
event add <<Paste>> <Button-2>
event add <<Save>> <Control-X><Control-S>
event add <<Save>> <Shift-F12>
if {[tk windowingsystem] eq "aqua"} {
    event add <<Save>> <Command-s>
}}
        {}
        {bind Entry <<Paste>> {%W insert [selection get]}}
        {}
        {event add <<Paste>> <Control-y> <Meta-Control-y>
bind Entry <Control-y> {puts Control-y}
bind Entry <<Paste>> {puts Paste}}
        {}
        {bind Entry <Control-y> {}
event add <<Paste>> <F6>}
        {}
        {for {set xy 0} {$xy < 200} {incr xy} {
    event generate . <Motion> -x $xy -y $xy -warp 1
    update
    after 50
}}
    }}
}
