# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "apply -- Cheat Sheet"
subtitle "Apply an anonymous function"
sections {
    {title "Synopsis" type code content {
        {apply func ?arg1 arg2? ...}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (1x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {proc(n)}
        {uplevel(n)}
    }}
    {title "Example" type code content {
        {proc map {lambda list} {
    set result {}
    foreach item $list {
        lappend result [apply $lambda $item]
    }
    return $result
}
map {x {return [string length $x]:$x}} {a bb ccc dddd}
      → 1:a 2:bb 3:ccc 4:dddd
map {x {expr {$x**2 + 3*$x - 2}}} {-4 -3 -2 -1 0 1 2 3 4}
      → 2 -2 -4 -4 -2 2 8 16 26}
        {}
        {set vbl "123abc"
trace add variable vbl write {apply {{v1 v2 op} {
    upvar 1 $v1 v
    puts "updated variable to "$v""
}}}
set vbl 123
set vbl abc}
    }}
}
