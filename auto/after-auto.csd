# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "after -- Cheat Sheet"
subtitle "Execute a command after a time delay"
sections {
    {title "Synopsis" type code content {
        {after ms
after ms ?script script script ...?
after cancel id
after cancel script script script ...
after idle ?script script script ...?
after info ?id?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{after} {after ms}}
        {{after} {after ms ?script script script ...?}}
        {{after} {after cancel id}}
        {{after} {after cancel script script ...}}
        {{after} {after idle script ?script script ...?}}
        {{after} {after info ?id?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (18x in dieser Page)}
        {.optarg -- Optional Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {concat(n)}
        {interp(n)}
        {timer(n)}
        {update(n)}
        {vwait(n)}
    }}
    {title "Example" type code content {
        {proc sleep {N} {
    after [expr {int($N * 1000)}]
}}
        {}
        {after [expr {1000 * 60 * 60 * 8}] wake_up}
        {}
        {proc doOneStep {} {
    if {[::my_calc::one_step]} {
        after idle [list after 0 doOneStep]
    }
}
doOneStep}
    }}
}
