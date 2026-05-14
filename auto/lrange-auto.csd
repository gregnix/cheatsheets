# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "lrange -- Cheat Sheet"
subtitle "Return one or more adjacent elements from a list"
sections {
    {title "Synopsis" type code content {
        {lrange list first last}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (3x in dieser Page)}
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
        {% lrange {a b c d e} 0 1
a b}
        {}
        {% lrange {a b c d e} end-2 end
c d e}
        {}
        {% lrange {a b c d e} 1 end-1
b c d}
        {}
        {% set var {some {elements to} select}
some {elements to} select
% lindex $var 1
elements to
% lrange $var 1 1
{elements to}}
    }}
}
