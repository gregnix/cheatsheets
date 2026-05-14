# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "selection -- Cheat Sheet"
subtitle "Manipulate the X selection"
sections {
    {title "Synopsis" type code content {
        {selection option ?arg? ...}
    }}
    {title "Subcommands" type table mono 1 content {
        {{clear} {selection clear ?-displayof window? ?-selection selection?}}
        {{get} {selection get ?-displayof window? ?-selection selection? ?-type type?}}
        {{handle} {selection handle ?-selection s? ?-type t? ?-format f? window command}}
        {{own} {selection own}}
        {{own} {selection own ?-command command? ?-selection selection? window}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (24x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {clipboard(n)}
    }}
    {title "Example" type code content {
        {set selContents [selection get -selection SECONDARY]}
        {}
        {foreach type [selection get -type TARGETS] {
   puts "Selection PRIMARY supports type $type"
}}
        {}
        {# Set up the data handler ready for incoming requests
set foo "This is a string with some data in it... blah blah"
selection handle -selection SECONDARY . getData
proc getData {offset maxChars} {
   puts "Retrieving selection starting at $offset"
   return [string range $::foo $offset [expr {$offset+$maxChars-1}]]
}
# Now we grab the selection itself
puts "Claiming selection"
selection own -command lost -selection SECONDARY .
proc lost {} {
   puts "Lost selection"
}}
    }}
}
