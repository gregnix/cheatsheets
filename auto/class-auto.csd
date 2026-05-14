# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "class -- Cheat Sheet"
subtitle "The class of all classes"
sections {
    {title "Synopsis" type code content {
        {package require tcl::oo
oo::class method ?arg ...?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{cls} {cls create name ?arg ...?}}
        {{cls} {cls new ?arg ...?}}
        {{cls} {cls createWithNamespace name nsName ?arg ...?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (12x in dieser Page)}
    }}
    {title "See also" type list content {
        {oo::define(n)}
        {oo::object(n)}
    }}
    {title "Example" type code content {
        {oo::class create fruit {
    method eat {} {
        puts "yummy!"
    }
}
oo::class create banana {
    superclass fruit
    constructor {} {
        my variable peeled
        set peeled 0
    }
    method peel {} {
        my variable peeled
        set peeled 1
        puts "skin now off"
    }
    method edible? {} {
        my variable peeled
        return $peeled
    }
    method eat {} {
        if {![my edible?]} {
            my peel
        }
        next
    }
}
set b [banana new]
$b eat               → prints "skin now off" and "yummy!"
fruit destroy
$b eat               → error "unknown command"}
    }}
}
