# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "lreverse -- Cheat Sheet"
subtitle "Reverse the order of a list"
sections {
    {title "Synopsis" type code content {
        {lreverse list}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (1x in dieser Page)}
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
        {lsearch(n)}
        {lseq(n)}
        {lset(n)}
        {lsort(n)}
    }}
    {title "Example" type code content {
        {lreverse {a a b c}
      → c b a a
lreverse {a b {c d} e f}
      → f e {c d} b a}
    }}
}
