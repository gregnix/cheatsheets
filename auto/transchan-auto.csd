# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "transchan -- Cheat Sheet"
subtitle "Command handler API for channel transforms implemented in Tcl code"
sections {
    {title "Synopsis" type code content {
        {chan push channel cmdPrefix
cmdPrefix clear handle
cmdPrefix drain handle
cmdPrefix finalize handle
cmdPrefix flush handle
cmdPrefix initialize handle mode
cmdPrefix limit? handle
cmdPrefix read handle buffer
cmdPrefix write handle buffer}
    }}
    {title "Subcommands" type table mono 1 content {
        {{cmdPrefix} {cmdPrefix clear handle}}
        {{cmdPrefix} {cmdPrefix finalize handle}}
        {{cmdPrefix} {cmdPrefix initialize handle mode}}
        {{cmdPrefix} {cmdPrefix drain handle}}
        {{cmdPrefix} {cmdPrefix limit? handle}}
        {{cmdPrefix} {cmdPrefix read handle buffer}}
        {{cmdPrefix} {cmdPrefix flush handle}}
        {{cmdPrefix} {cmdPrefix write handle buffer}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (19x in dieser Page)}
    }}
    {title "See also" type list content {
        {chan(n)}
        {refchan(n)}
    }}
}
