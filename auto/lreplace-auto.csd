# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "lreplace -- Cheat Sheet"
subtitle "Replace elements in a list with new elements"
sections {
    {title "Synopsis" type code content {
        {lreplace list first last ?element element? ...}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (3x in dieser Page)}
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
        {lpop(n)}
        {lrange(n)}
        {lremove(n)}
        {lrepeat(n)}
        {lreverse(n)}
        {lsearch(n)}
        {lseq(n)}
        {lset(n)}
        {lsort(n)}
        {string(n)}
    }}
    {title "Example" type code content {
        {% lreplace {a b c d e} 1 1 foo
a foo c d e}
        {}
        {% lreplace {a b c d e} 1 2 three more elements
a three more elements d e}
        {}
        {% set var {a b c d e}
a b c d e
% set var [lreplace $var end end]
a b c d}
        {}
        {proc lremove {listVariable value} {
    upvar 1 $listVariable var
    set idx [lsearch -exact $var $value]
    set var [lreplace $var $idx $idx]
}}
        {}
        {% set var {a b c d e}
a b c d e
% set var [lreplace $var 12345 end+2 f g h i]
a b c d e f g h i}
    }}
}
