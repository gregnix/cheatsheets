# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "lfilter -- Cheat Sheet"
subtitle "Select elements from a list based on an expression"
sections {
    {title "Synopsis" type code content {
        {lfilter varname list expression}
        {lfilter varlist1 list1 ?varlist2 list2? ... body}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (6x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {dict(n)}
        {foreach(n)}
        {lmap(n)}
        {lsearch(n)}
    }}
    {title "Example" type code content {
        {lfilter x {0 2 4 1 3 5 10 8 6 11 9 7} {
    expr {($x % 2) == 1}
}
# The result is "1 3 5 11 9 7"}
        {}
        {lfilter x [lseq 10] y [lseq 0 .. 1 by 0.1] {
    expr {$y > 0.3 && $y < 0.7}
}
# The result is "4 5 6"}
        {}
        {set sentence "The quick brown fox jumps over the lazy dog."
lfilter word [split $sentence] {
    expr {[string length $word] >= 5}
}
# The result is "quick brown jumps"}
        {}
        {set usernames {tom bob steve dood}
lfilter word $usernames {
    string equal $word [string reverse $word]
}
# The result is "bob dood"}
    }}
}
