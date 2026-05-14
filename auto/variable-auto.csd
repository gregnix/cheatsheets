# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "variable -- Cheat Sheet"
subtitle "Create and initialize a namespace variable"
sections {
    {title "Synopsis" type code content {
        {variable name}
        {variable ?name value? ...}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (1x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {global(n)}
        {namespace(n)}
        {upvar(n)}
    }}
    {title "Example" type code content {
        {namespace eval foo {
    variable bar 12345
}}
        {}
        {namespace eval someNS {
    variable someAry
    array set someAry {
        someName  someValue
        otherName otherValue
    }
}}
        {}
        {namespace eval foo {
    proc spong {} {
        # Variable in this namespace
        variable bar
        puts "bar is $bar"
        # Variable in another namespace
        variable ::someNS::someAry
        parray someAry
    }
}}
    }}
}
