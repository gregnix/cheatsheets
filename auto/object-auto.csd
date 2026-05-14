# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "object -- Cheat Sheet"
subtitle "The root class of the class hierarchy"
sections {
    {title "Synopsis" type code content {
        {package require tcl::oo
oo::object method ?arg ...?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{destroy} {obj destroy}}
        {{eval} {obj eval ?arg ...?}}
        {{unknown} {obj unknown ?methodName? ?arg ...?}}
        {{variable} {obj variable ?varName ...?}}
        {{varname} {obj varname varName}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (7x in dieser Page)}
        {.optarg -- Optional Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {my(n)}
        {oo::class(n)}
    }}
    {title "Example" type code content {
        {set obj [oo::object new]
$obj foo             → error "unknown method foo"
oo::objdefine $obj method foo {} {
    my variable count
    puts "bar[incr count]"
}
$obj foo             → prints "bar1"
$obj foo             → prints "bar2"
$obj variable count  → error "unknown method variable"
$obj destroy
$obj foo             → error "unknown command obj"}
    }}
}
