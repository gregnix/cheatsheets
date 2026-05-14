# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "catch -- Cheat Sheet"
subtitle "Evaluate script and trap exceptional returns"
sections {
    {title "Synopsis" type code content {
        {catch script ?resultVarName? ?optionsVarName?}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (1x in dieser Page)}
        {.optarg -- Optional Argument (2x in dieser Page)}
    }}
    {title "See also" type list content {
        {break(n)}
        {continue(n)}
        {dict(n)}
        {error(n)}
        {errorCode(n)}
        {errorInfo(n)}
        {info(n)}
        {return(n)}
    }}
    {title "Example" type code content {
        {if { [catch {open $someFile w} fid] } {
    puts stderr "Could not open $someFile for writingn$fid"
    exit 1
}}
    }}
}
