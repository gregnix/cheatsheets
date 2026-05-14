# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "my -- Cheat Sheet"
subtitle "Invoke any method of current object or its class"
sections {
    {title "Synopsis" type code content {
        {package require tcl::oo
my methodName ?arg ...?
myclass methodName ?arg ...?}
    }}
    {title "See also" type list content {
        {next(n)}
        {oo::object(n)}
        {self(n)}
    }}
    {title "Example" type code content {
        {oo::class create c {
    method count {} {
        my variable counter
        puts [incr counter]
    }
}
c create o
o count              → prints "1"
o count              → prints "2"
o count              → prints "3"}
        {}
        {oo::class create HasCallback {
    method makeCallback {} {
        return [namespace code {
            my Callback
        }]
    }
    method Callback {args} {
        puts "callback: $args"
    }
}
set o [HasCallback new]
trace add variable xyz write [$o makeCallback]
set xyz "called"     → prints "callback: xyz {} write"}
        {}
        {oo::class create CountedSteps {
    self {
        variable count
        method Count {} {
            return [incr count]
        }
    }
    method advanceTwice {} {
        puts "in [self] step A: [myclass Count]"
        puts "in [self] step B: [myclass Count]"
    }
}
CountedSteps create x
CountedSteps create y
x advanceTwice       → prints "in ::x step A: 1"
                     → prints "in ::x step B: 2"
y advanceTwice       → prints "in ::y step A: 3"
                     → prints "in ::y step B: 4"
x advanceTwice       → prints "in ::x step A: 5"
                     → prints "in ::x step B: 6"
y advanceTwice       → prints "in ::y step A: 7"
                     → prints "in ::y step B: 8"}
    }}
}
