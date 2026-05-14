# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "lpop -- Cheat Sheet"
subtitle "Get and remove an element in a list"
sections {
    {title "Synopsis" type code content {
        {lpop ?varName ?index? ...}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.optdot -- Variadic Argument (1x in dieser Page)}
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
        {lrange(n)}
        {lremove(n)}
        {lrepeat(n)}
        {lreplace(n)}
        {lreverse(n)}
        {lsearch(n)}
        {lseq(n)}
        {lset(n)}
        {lsort(n)}
        {string(n)}
    }}
    {title "Example" type code content {
        {set x [list [list a b c] [list d e f] [list g h i]]
      → {a b c} {d e f} {g h i}}
        {}
        {lpop x 0
      → {d e f} {g h i}
lpop x 2
      → {a b c} {d e f}
lpop x end
      → {a b c} {d e f}
lpop x end-1
      → {a b c} {g h i}
lpop x 2 1
      → {a b c} {d e f} {g i}
lpop x 2 3 j
      → list index out of range}
        {}
        {set x [list [list [list a b] [list c d]] 
            [list [list e f] [list g h]]]
      → {{a b} {c d}} {{e f} {g h}}}
        {}
        {lpop x 1 1 0
      → {{a b} {c d}} {{e f} h}}
    }}
}
