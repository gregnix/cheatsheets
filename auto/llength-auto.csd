# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "llength -- Cheat Sheet"
subtitle "Count the number of elements in a list"
sections {
    {title "Synopsis" type code content {
        {llength list}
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
        {% llength {a b c d e}
5
% llength {a b c}
3
% llength {}
0}
        {}
        {% llength {a b {c d} e}
4
% llength {a b { } c d e}
6}
        {}
        {% set var { }; puts "[string length $var],[llength $var]"
1,0}
    }}
}
