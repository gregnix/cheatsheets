# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "timer -- Cheat Sheet"
subtitle "timer events for monotonic and wall clock time"
sections {
    {title "Synopsis" type code content {
        {timer in delay unit script
timer at timepoint unit script
timer idle script
timer sleep for delay ?unit?
timer sleep until timepoint ?unit?
timer cancel id
timer info ?id?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{timer} {timer in delay unit script}}
        {{The} {The command after ms script may also be used to register monotonic clock timer events.}}
        {{timer} {timer at timepoint unit script}}
        {{Wall} {Wall clock events have second priority after monotonic clock events.}}
        {{timer} {timer idle script}}
        {{timer} {timer wait for delay ?unit?}}
        {{timer} {timer wait until timepoint ?unit?}}
        {{after} {after cancel id}}
        {{timer} {timer info ?id?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (42x in dieser Page)}
        {.optarg -- Optional Argument (3x in dieser Page)}
    }}
    {title "See also" type list content {
        {concat(n)}
        {interp(n)}
        {timer(n)}
        {update(n)}
        {vwait(n)}
    }}
    {title "Example" type code content {
        {time at [clock add [clock seconds] 24 hours] seconds wake_up}
    }}
}
