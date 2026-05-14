# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "set -- Cheat Sheet"
subtitle "Read and write variables"
sections {
    {title "Synopsis" type code content {
        {set varName ?value?}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (1x in dieser Page)}
        {.optarg -- Optional Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {expr(n)}
        {global(n)}
        {namespace(n)}
        {proc(n)}
        {trace(n)}
        {unset(n)}
        {upvar(n)}
        {variable(n)}
    }}
    {title "Example" type code content {
        {set r [expr {rand()}]}
        {}
        {set anAry(msg) "Hello, World!"}
        {}
        {set elemName "msg"
set anAry($elemName) "Hello, World!"}
        {}
        {set in0 "small random"
set in1 "large random"
set vbl in[expr {rand() >= 0.5}]
set out [set $vbl]}
    }}
}
