# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "expr -- Cheat Sheet"
subtitle "Evaluate an expression"
sections {
    {title "Synopsis" type code content {
        {expr arg ?arg arg? ...}
    }}
    {title "Subcommands" type table mono 1 content {
        {{A} {A}}
        {{A} {A boolean value}}
        {{A} {A variable}}
        {{A} {A string enclosed in double-quotes}}
        {{A} {A string enclosed in braces.}}
        {{A} {A Tcl command enclosed in brackets}}
        {{A} {A function call.}}
        {{x} {x ? y : z}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (23x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {array(n)}
        {for(n)}
        {if(n)}
        {mathfunc(n)}
        {mathop(n)}
        {namespace(n)}
        {proc(n)}
        {string(n)}
        {Tcl(n)}
        {while(n)}
    }}
    {title "Example" type code content {
        {expr {"0x03" > "2"}}
        {}
        {expr {"0y" > "0x12"}}
        {}
        {expr {"0x03" gt "2"}}
        {}
        {proc tcl::mathfunc::calc {x y} {
    expr { ($x**2 - $y**2) / exp($x**2 + $y**2) }
}}
        {}
        {# convert from ($radius,$angle)
set x [expr { $radius * cos($angle) }]
set y [expr { $radius * sin($angle) }]}
        {}
        {# convert from ($x,$y)
set radius [expr { hypot($y, $x) }]
set angle  [expr { atan2($y, $x) }]}
        {}
        {puts "a and b are [expr {$a eq $b ? {equal} : {different}}]"}
        {}
        {set isTrue [expr {
    # Does the environment variable exist, and...
    [info exists ::env(SOME_ENV_VAR)] &&
    # ...does it contain a proper true value?
    [string is true -strict $::env(SOME_ENV_VAR)]
}]}
        {}
        {set randNum [expr { int(100 * rand()) }]}
    }}
}
