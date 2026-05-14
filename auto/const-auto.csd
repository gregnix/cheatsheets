# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "const -- Cheat Sheet"
subtitle "Create and initialize a constant"
sections {
    {title "Synopsis" type code content {
        {const varName value}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (2x in dieser Page)}
    }}
    {title "See also" type list content {
        {proc(n)}
        {namespace(n)}
        {set(n)}
        {unset(n)}
    }}
    {title "Example" type code content {
        {proc foo {a b} {
    const BAR 12345
    return [expr {$a + $b + $BAR}]
}}
        {}
        {namespace eval someNS {
    const FOO_MATCHER {(?i)}mfooM}
    proc findFoos str {
        variable FOO_MATCHER
        regexp -all $FOO_MATCHER $str
    }
    proc findFooIndices str {
        variable FOO_MATCHER
        regexp -all -indices $FOO_MATCHER $str
    }
)}
        {}
        {proc foo {n} {
    set result {}
    for {set i 0} {$i < $n} {incr i} {
        const X 123
	lappend result [expr {$X + $i**2}]
    }
}}
    }}
}
