# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "self -- Cheat Sheet"
subtitle "Current method call introspection"
sections {
    {title "Synopsis" type code content {
        {package require tcl::oo
self ?subcommand?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{self} {self call}}
        {{self} {self caller}}
        {{self} {self class}}
        {{self} {self filter}}
        {{self} {self method}}
        {{self} {self namespace}}
        {{self} {self next}}
        {{self} {self object}}
        {{self} {self target}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (9x in dieser Page)}
    }}
    {title "See also" type list content {
        {info(n)}
        {next(n)}
    }}
    {title "Example" type code content {
        {oo::class create c {
    method foo {} {
        puts "this is the [self] object"
    }
}
c create a
c create b
a foo                → prints "this is the ::a object"
b foo                → prints "this is the ::b object"}
        {}
        {oo::class create c {
    method x {} {
        puts "Cls: [self call]"
    }
}
c create a
oo::objdefine a {
    method x {} {
        puts "Obj: [self call]"
        next
        puts "Obj: [self call]"
    }
}
a x     → Obj: {{method x object method} {method x ::c method}} 0
        → Cls: {{method x object method} {method x ::c method}} 1
        → Obj: {{method x object method} {method x ::c method}} 0}
    }}
}
