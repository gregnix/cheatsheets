# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "for -- Cheat Sheet"
subtitle "'For' loop"
sections {
    {title "Synopsis" type code content {
        {for start test next body}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (4x in dieser Page)}
    }}
    {title "See also" type list content {
        {break(n)}
        {continue(n)}
        {foreach(n)}
        {while(n)}
    }}
    {title "Example" type code content {
        {for {set x 0} {$x<10} {incr x} {
    puts "x is $x"
}}
        {}
        {for {set x 0} $x<10 {incr x} {
    puts "x is $x"
}}
        {}
        {for {set x 1} {$x<=1024} {set x [expr {$x * 2}]} {
    puts "x is $x"
}}
    }}
}
