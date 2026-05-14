# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "concat -- Cheat Sheet"
subtitle "Join lists together"
sections {
    {title "Synopsis" type code content {
        {concat ?arg arg? ...}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {append(n)}
        {eval(n)}
        {join(n)}
        {list(n)}
    }}
    {title "Example" type code content {
        {% concat a b {c d e} {f {g h}}
a b c d e f {g h}}
        {}
        {% concat " a b {c   " d "  e} f"
a b {c d e} f}
        {}
        {% concat "a   b   c" { d e f }
a   b   c d e f}
        {}
        {% list {*}"a   b   c" {*}{ d e f }
a b c d e f}
    }}
}
