# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "idna -- Cheat Sheet"
subtitle "Support for normalization of Internationalized Domain Names"
sections {
    {title "Synopsis" type code content {
        {package require tcl::idna 1.0
tcl::idna decode hostname
tcl::idna encode hostname
tcl::idna puny decode string ?case?
tcl::idna puny encode string ?case?
tcl::idna version}
    }}
    {title "Subcommands" type table mono 1 content {
        {{tcl::idna} {tcl::idna puny decode string ?case?}}
        {{tcl::idna} {tcl::idna puny encode string ?case?}}
        {{tcl::idna} {tcl::idna decode hostname}}
        {{tcl::idna} {tcl::idna encode hostname}}
        {{tcl::idna} {tcl::idna puny subcommand ...}}
        {{tcl::idna} {tcl::idna version}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (14x in dieser Page)}
        {.optarg -- Optional Argument (2x in dieser Page)}
    }}
    {title "See also" type list content {
        {http(n)}
        {cookiejar(n)}
    }}
}
