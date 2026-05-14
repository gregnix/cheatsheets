# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "ledit -- Cheat Sheet"
subtitle "Replace elements of a list stored in variable"
sections {
    {title "Synopsis" type code content {
        {ledit listVar first last ?value value? ...}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (3x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {list(n)}
        {lappend(n)}
        {lassign(n)}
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
        {string(n)}
    }}
    {title "Example" type code content {
        {set lst {c d e f g}
      → c d e f g
ledit lst -1 -1 a b
      → a b c d e f g}
        {}
        {ledit lst end+1 end+1 h i
      → a b c d e f g h i}
        {}
        {ledit lst 2 3
      → a b e f g h i}
        {}
        {ledit lst 2 3 x y z
      → a b x y z g h i
set lst
      → a b x y z g h i}
    }}
}
