# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "array -- Cheat Sheet"
subtitle "Manipulate array variables"
sections {
    {title "Synopsis" type code content {
        {array option arrayName ?arg arg? ...}
    }}
    {title "Subcommands" type table mono 1 content {
        {{default} {array default exists arrayName}}
        {{default} {array default get arrayName}}
        {{default} {array default set arrayName value}}
        {{default} {array default unset arrayName}}
        {{anymore} {array anymore arrayName searchId}}
        {{default} {array default subcommand arrayName args...}}
        {{donesearch} {array donesearch arrayName searchId}}
        {{exists} {array exists arrayName}}
        {{for} {array for {keyVariable valueVariable} arrayName body}}
        {{get} {array get arrayName ?pattern?}}
        {{names} {array names arrayName ?mode? ?pattern?}}
        {{nextelement} {array nextelement arrayName searchId}}
        {{set} {array set arrayName list}}
        {{size} {array size arrayName}}
        {{startsearch} {array startsearch arrayName}}
        {{statistics} {array statistics arrayName}}
        {{unset} {array unset arrayName ?pattern?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (33x in dieser Page)}
        {.optarg -- Optional Argument (4x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {list(n)}
        {string(n)}
        {variable(n)}
        {trace(n)}
        {foreach(n)}
    }}
    {title "Example" type code content {
        {array set colorcount {
    red   1
    green 5
    blue  4
    white 9
}
foreach {color count} [array get colorcount] {
    puts "Color: $color Count: $count"
}
  → Color: blue Count: 4
    Color: white Count: 9
    Color: green Count: 5
    Color: red Count: 1
foreach color [array names colorcount] {
    puts "Color: $color Count: $colorcount($color)"
}
  → Color: blue Count: 4
    Color: white Count: 9
    Color: green Count: 5
    Color: red Count: 1
foreach color [lsort [array names colorcount]] {
    puts "Color: $color Count: $colorcount($color)"
}
  → Color: blue Count: 4
    Color: green Count: 5
    Color: red Count: 1
    Color: white Count: 9
array statistics colorcount
  → 4 entries in table, 4 buckets
    number of buckets with 0 entries: 1
    number of buckets with 1 entries: 2
    number of buckets with 2 entries: 1
    number of buckets with 3 entries: 0
    number of buckets with 4 entries: 0
    number of buckets with 5 entries: 0
    number of buckets with 6 entries: 0
    number of buckets with 7 entries: 0
    number of buckets with 8 entries: 0
    number of buckets with 9 entries: 0
    number of buckets with 10 or more entries: 0
    average search distance for entry: 1.2}
    }}
}
