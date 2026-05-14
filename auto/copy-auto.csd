# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "copy -- Cheat Sheet"
subtitle "Create copies of objects and classes"
sections {
    {title "Synopsis" type code content {
        {package require tcl::oo
oo::copy sourceObject ?targetObject? ?targetNamespace?}
    }}
    {title "See also" type list content {
        {oo::class(n)}
        {oo::define(n)}
        {oo::object(n)}
    }}
    {title "Example" type code content {
        {oo::object create src
oo::objdefine src method msg {} {puts foo}
oo::copy src dst
oo::objdefine src method msg {} {puts bar}
src msg              → prints "bar"
dst msg              → prints "foo"}
    }}
}
