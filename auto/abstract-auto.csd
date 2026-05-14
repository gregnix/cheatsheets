# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "abstract -- Cheat Sheet"
subtitle "A class that does not allow direct instances of itself"
sections {
    {title "Synopsis" type code content {
        {package require tcl::oo
oo::abstract method ?arg ...?}
    }}
    {title "See also" type list content {
        {oo::define(n)}
        {oo::object(n)}
    }}
    {title "Example" type code content {
        {oo::abstract create fruit {
    method eat {} {
        puts "yummy!"
    }
}
oo::class create banana {
    superclass fruit
    method peel {} {
        puts "skin now off"
    }
}
set b [banana new]
$b peel              → prints 'skin now off'
$b eat               → prints 'yummy!'
set f [fruit new]    → error 'unknown method "new"...'}
    }}
}
