# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "proc -- Cheat Sheet"
subtitle "Create a Tcl procedure"
sections {
    {title "Synopsis" type code content {
        {proc name args body}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (3x in dieser Page)}
    }}
    {title "See also" type list content {
        {info(n)}
        {unknown(n)}
    }}
    {title "Example" type code content {
        {proc printSumProduct {x y} {
    set sum [expr {$x + $y}]
    set prod [expr {$x * $y}]
    puts "sum is $sum, product is $prod"
    return "OK"
}}
        {}
        {proc printArguments args {
    foreach arg $args {
        puts $arg
    }
}}
        {}
        {proc mult {varName {multiplier 2}} {
    upvar 1 $varName var
    set var [expr {$var * $multiplier}]
}}
    }}
}
