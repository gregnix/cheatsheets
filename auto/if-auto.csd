# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "if -- Cheat Sheet"
subtitle "Execute scripts conditionally"
sections {
    {title "Synopsis" type code content {
        {if expr1 ?then? body1 elseif expr2 ?then? body2 elseif ... ?else? ?bodyN?}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (4x in dieser Page)}
        {.lit -- Mandatory Literal-Argument (bold) (3x in dieser Page)}
        {.optarg -- Optional Argument (1x in dieser Page)}
        {.optlit -- Optional Literal-Argument (3x in dieser Page)}
    }}
    {title "See also" type list content {
        {expr(n)}
        {for(n)}
        {foreach(n)}
    }}
    {title "Example" type code content {
        {if {$vbl == 1} { puts "vbl is one" }}
        {}
        {if {$vbl == 1} {
    puts "vbl is one"
} else {
    puts "vbl is not one"
}}
        {}
        {if {$vbl == 1} {
    puts "vbl is one"
} elseif {$vbl == 2} {
    puts "vbl is two"
} else {
    puts "vbl is not one or two"
}}
        {}
        {if {
    $vbl == 1
    || $vbl == 2
    || $vbl == 3
} then {
    puts "vbl is one, two or three"
}}
    }}
}
