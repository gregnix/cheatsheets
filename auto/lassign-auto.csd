# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "lassign -- Cheat Sheet"
subtitle "Assign list elements to variables"
sections {
    {title "Synopsis" type code content {
        {lassign list ?varName? ...}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (1x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {list(n)}
        {lappend(n)}
        {ledit(n)}
        {lindex(n)}
        {linsert(n)}
        {llength(n)}
        {lmap(n)}
        {lpop(n)}
        {lrange(n)}
        {lremove(n)}
        {lrepeat(n)}
        {lreplace(n)}
        {lreverse(n)}
        {lsearch(n)}
        {lseq(n)}
        {lset(n)}
        {lsort(n)}
    }}
    {title "Example" type code content {
        {lassign {a b c} x y z       ;# Empty return
puts $x                     ;# Prints "a"
puts $y                     ;# Prints "b"
puts $z                     ;# Prints "c"
lassign {d e} x y z         ;# Empty return
puts $x                     ;# Prints "d"
puts $y                     ;# Prints "e"
puts $z                     ;# Prints ""
lassign {f g h i} x y       ;# Returns "h i"
puts $x                     ;# Prints "f"
puts $y                     ;# Prints "g"}
        {}
        {set ::argv [lassign $::argv argumentToReadOff]}
    }}
}
