# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "bind -- Cheat Sheet"
subtitle "Arrange for X events to invoke Tcl scripts"
sections {
    {title "Synopsis" type code content {
        {bind tag ?sequence? ?+? ?script?}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (1x in dieser Page)}
        {.optarg -- Optional Argument (2x in dieser Page)}
        {.optlit -- Optional Literal-Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {bgerror(n)}
        {bindtags(n)}
        {event(n)}
        {focus(n)}
        {grab(n)}
        {keysyms(n)}
    }}
    {title "Example" type code content {
        {bind . <Double-1> {
    puts "hi from (%x,%y)"
}}
        {}
        {set keysym "Press any key"
pack [label .l -textvariable keysym -padx 2m -pady 1m]
bind . <Key> {
    set keysym "You pressed %K"
}}
    }}
}
