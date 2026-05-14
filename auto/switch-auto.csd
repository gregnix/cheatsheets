# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "switch -- Cheat Sheet"
subtitle "Evaluate one of several scripts, depending on a given value"
sections {
    {title "Synopsis" type code content {
        {switch ?options? value pattern body ?pattern body? ...}
        {switch ?options? value (pattern body ?pattern body? ...}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (6x in dieser Page)}
        {.optarg -- Optional Argument (2x in dieser Page)}
        {.optdot -- Variadic Argument (2x in dieser Page)}
    }}
    {title "See also" type list content {
        {for(n)}
        {if(n)}
        {regexp(n)}
    }}
    {title "Example" type code content {
        {set foo "abc"
switch abc a - b {expr {1}} $foo {expr {2}} default {expr {3}}}
        {}
        {switch -glob aaab {
    a*b     -
    b       {expr {1}}
    a*      {expr {2}}
    default {expr {3}}
}}
        {}
        {switch xyz {
    a -
    b {
        # Correct Comment Placement
        expr {1}
    }
    c {
        expr {2}
    }
    default {
        expr {3}
    }
}}
        {}
        {switch -regexp -matchvar foo -- $bar {
    a(b*)c {
        puts "Found [string length [lindex $foo 1]] 'b's"
    }
    d(e*)f(g*)h {
        puts "Found [string length [lindex $foo 1]] 'e's and
                [string length [lindex $foo 2]] 'g's"
    }
}}
        {}
        {proc example args {
    switch -integer -- [llength $args] {
        0 {
            puts "no arguments"
        }
        1 {
            puts "one argument: [lindex $args 0]"
        }
        default {
            puts "many arguments: $args"
        }
    }
}}
    }}
}
