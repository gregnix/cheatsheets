# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "info -- Cheat Sheet"
subtitle "Information about the state of the Tcl interpreter"
sections {
    {title "Synopsis" type code content {
        {info option ?arg arg? ...}
    }}
    {title "Subcommands (1/4)" type table mono 1 content {
        {{source} {source}}
        {{proc} {proc}}
        {{eval} {eval}}
        {{precompiled} {precompiled}}
        {{type} {type}}
        {{line} {line}}
        {{file} {file}}
        {{cmd} {cmd}}
        {{proc} {proc}}
        {{lambda} {lambda}}
        {{level} {level}}
        {{args} {info args procname}}
        {{body} {info body procname}}
        {{class} {info class subcommand class ?arg ...}}
        {{cmdcount} {info cmdcount}}
        {{cmdtype} {info cmdtype commandName}}
        {{commands} {info commands ?pattern?}}
        {{complete} {info complete command}}
        {{constant} {info constant varName}}
        {{consts} {info consts ?pattern?}}
        {{coroutine} {info coroutine}}
        {{default} {info default procname parameter varname}}
        {{errorstack} {info errorstack ?interp?}}
        {{exists} {info exists varName}}
        {{frame} {info frame ?depth?}}
    }}
    {title "Subcommands (2/4)" type table mono 1 content {
        {{functions} {info functions ?pattern?}}
        {{globals} {info globals ?pattern?}}
        {{hostname} {info hostname}}
        {{level} {info level ?level?}}
        {{library} {info library}}
        {{loaded} {info loaded ?interp? ?prefix?}}
        {{locals} {info locals ?pattern?}}
        {{nameofexecutable} {info nameofexecutable}}
        {{object} {info object subcommand object ?arg ...}}
        {{patchlevel} {info patchlevel}}
        {{procs} {info procs ?pattern?}}
        {{script} {info script ?filename?}}
        {{sharedlibextension} {info sharedlibextension}}
        {{tclversion} {info tclversion}}
        {{vars} {info vars ?pattern?}}
        {{public} {public}}
        {{unexported} {unexported}}
        {{private} {private}}
        {{class} {info class call class method}}
        {{class} {info class constructor class}}
        {{class} {info class definition class method}}
        {{class} {info class definitionnamespace class ?kind?}}
        {{class} {info class destructor class}}
        {{class} {info class filters class}}
        {{class} {info class forward class method}}
    }}
    {title "Subcommands (3/4)" type table mono 1 content {
        {{class} {info class instances class ?pattern?}}
        {{class} {info class methods class ?options...?}}
        {{class} {info class methodtype class method}}
        {{class} {info class mixins class}}
        {{class} {info class properties class ?options...}}
        {{class} {info class subclasses class ?pattern?}}
        {{class} {info class superclasses class}}
        {{class} {info class variables class ?-private?}}
        {{object} {info object isa class object}}
        {{object} {info object isa metaclass object}}
        {{object} {info object isa mixin object class}}
        {{object} {info object isa object object}}
        {{object} {info object isa typeof object class}}
        {{public} {public}}
        {{unexported} {unexported}}
        {{private} {private}}
        {{object} {info object call object method}}
        {{object} {info object class object ?className?}}
        {{object} {info object creationid object}}
        {{object} {info object definition object method}}
        {{object} {info object filters object}}
        {{object} {info object forward object method}}
        {{object} {info object isa category object ?arg?}}
        {{object} {info object methods object ?option...?}}
        {{object} {info object methodtype object method}}
    }}
    {title "Subcommands (4/4)" type table mono 1 content {
        {{object} {info object mixins object}}
        {{object} {info object namespace object}}
        {{object} {info object properties object ?options...}}
        {{object} {info object variables object ?-private?}}
        {{object} {info object vars object ?pattern?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (104x in dieser Page)}
        {.optarg -- Optional Argument (23x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {global(n)}
        {oo::class(n)}
        {oo::define(n)}
        {oo::object(n)}
        {proc(n)}
        {self(n)}
        {tcl_library(n)}
        {tcl_patchLevel(n)}
        {tcl_version(n)}
    }}
    {title "Example" type code content {
        {proc printProc {procName} {
    set result [list proc $procName]
    set formals {}
    foreach var [info args $procName] {
        if {[info default $procName $var def]} {
            lappend formals [list $var $def]
        } else {
            # Still need the list-quoting because variable
            # names may properly contain spaces.
            lappend formals [list $var]
        }
    }
    puts [lappend result $formals [info body $procName]]
}}
        {}
        {oo::class create c
c create o
puts [info object class o]
                     → prints "::c"
puts [info object class c]
                     → prints "::oo::class"}
        {}
        {proc getDef {obj method} {
    foreach inf [info object call $obj $method] {
        lassign $inf calltype name locus methodtype
        # Assume no forwards or filters, and hence no $calltype
        # or $methodtype checks...
        if {$locus eq "object"} {
            return [info object definition $obj $name]
        } else {
            return [info class definition $locus $name]
        }
    }
    error "no definition for $method"
}}
        {}
        {proc getDef {obj method} {
    if {$method in [info object methods $obj]} {
        # Assume no forwards
        return [info object definition $obj $method]
    }
    set cls [info object class $obj]
    while {$method ni [info class methods $cls]} {
        # Assume the simple case
        set cls [lindex [info class superclass $cls] 0]
        if {$cls eq ""} {
            error "no definition for $method"
        }
    }
    # Assume no forwards
    return [info class definition $cls $method]
}}
    }}
}
