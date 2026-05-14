# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "link -- Cheat Sheet"
subtitle "Create link from command to method of object"
sections {
    {title "Synopsis" type code content {
        {package require tcl::oo
link methodName ?...?
link {commandName methodName} ?...?}
    }}
    {title "See also" type list content {
        {interp(n)}
        {my(n)}
        {oo::class(n)}
        {oo::define(n)}
    }}
    {title "Example" type code content {
        {oo::class create ABC {
    method Foo {} {
        puts "This is Foo in [self]"
    }
    constructor {} {
        link Foo
        # The method Foo is now directly accessible as Foo here
        link {bar Foo}
        # The method Foo is now directly accessible as bar
        link {::ExternalCall Foo}
        # The method Foo is now directly accessible in the global
        # namespace as ExternalCall
    }
    method grill {} {
        puts "Step 1:"
        Foo
        puts "Step 2:"
        bar
    }
}
ABC create abc
abc grill
        → Step 1:
        → This is Foo in ::abc
        → Step 2:
        → This is Foo in ::abc
# Direct access via the linked command
puts "Step 3:"; ExternalCall
        → Step 3:
        → This is Foo in ::abc}
        {}
        {oo::class create Ex {
    constructor {} {
        link a b c
        # The methods a, b, and c (defined below) are all now
        # directly accessible within methods under their own names.
    }
    method a {} {
        puts "This is a"
    }
    method b {x} {
        puts "This is b($x)"
    }
    method c {y z} {
        puts "This is c($y,$z)"
    }
    method call {p q r} {
        a
        b $p
        c $q $r
    }
}
set o [Ex new]
$o call 3 5 7
        → This is a
        → This is b(3)
        → This is c(5,7)}
    }}
}
