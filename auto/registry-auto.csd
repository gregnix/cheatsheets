# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "registry -- Cheat Sheet"
subtitle "Manipulate the Windows registry"
sections {
    {title "Synopsis" type code content {
        {tcl::registry ?-mode? option keyName ?arg arg ...?
package require registry 1.4
registry ?-mode? option keyName ?arg arg ...?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{registry} {registry broadcast keyName ?-timeout milliseconds?}}
        {{registry} {registry delete keyName ?valueName?}}
        {{registry} {registry get keyName valueName}}
        {{registry} {registry keys keyName ?pattern?}}
        {{registry} {registry set keyName ?valueName data ?type??}}
        {{registry} {registry type keyName valueName}}
        {{registry} {registry values keyName ?pattern?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (20x in dieser Page)}
        {.optarg -- Optional Argument (4x in dieser Page)}
    }}
}
