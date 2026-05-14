# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "lset -- Cheat Sheet"
subtitle "Change an element in a list"
sections {
    {title "Synopsis" type code content {
        {lset varName ?index ...? newValue}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (4x in dieser Page)}
    }}
    {title "See also" type list content {
        {list(n)}
        {lappend(n)}
        {lassign(n)}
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
        {lsort(n)}
        {string(n)}
    }}
    {title "Example" type code content {
        {set x [list [list a b c] [list d e f] [list g h i]]
      → {a b c} {d e f} {g h i}}
        {}
        {lset x {j k l}
      → j k l
lset x {} {j k l}
      → j k l
lset x 0 j
      → j {d e f} {g h i}
lset x 2 j
      → {a b c} {d e f} j
lset x end j
      → {a b c} {d e f} j
lset x end-1 j
      → {a b c} j {g h i}
lset x 2 1 j
      → {a b c} {d e f} {g j i}
lset x {2 1} j
      → {a b c} {d e f} {g j i}
lset x {2 3} j
      → {a b c} {d e f} {g h i j}
lset x {2 4} j
      → list index out of range}
        {}
        {set x [list [list [list a b] [list c d]] 
            [list [list e f] [list g h]]]
      → {{a b} {c d}} {{e f} {g h}}}
        {}
        {lset x 1 1 0 j
      → {{a b} {c d}} {{e f} {j h}}
lset x {1 1 0} j
      → {{a b} {c d}} {{e f} {j h}}}
    }}
}
