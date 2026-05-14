# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "memory -- Cheat Sheet"
subtitle "Control Tcl memory debugging capabilities"
sections {
    {title "Synopsis" type code content {
        {memory option ?arg arg? ...}
    }}
    {title "Subcommands" type table mono 1 content {
        {{active} {memory active file}}
        {{break_on_malloc} {memory break_on_malloc count}}
        {{info} {memory info}}
        {{init} {memory init [on|off]}}
        {{objs} {memory objs file}}
        {{onexit} {memory onexit file}}
        {{tag} {memory tag string}}
        {{trace} {memory trace [on|off]}}
        {{trace_on_at_malloc} {memory trace_on_at_malloc count}}
        {{validate} {memory validate [on|off]}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (10x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
}
