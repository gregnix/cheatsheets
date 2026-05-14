# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "mathop -- Cheat Sheet"
subtitle "Mathematical operators as Tcl commands"
sections {
    {title "Synopsis" type code content {
        {package require Tcl 8.5-
::tcl::mathop::! number
::tcl::mathop::~ number
::tcl::mathop::+ ?number ...?
::tcl::mathop::- number ?number ...?
::tcl::mathop::* ?number ...?
::tcl::mathop::/ number ?number ...?
::tcl::mathop::% number number
::tcl::mathop::** ?number ...?
::tcl::mathop::& ?number ...?
::tcl::mathop::| ?number ...?
::tcl::mathop::^ ?number ...?
::tcl::mathop::<< number number
::tcl::mathop::>> number number
::tcl::mathop::== ?arg ...?
::tcl::mathop::!= arg arg
::tcl::mathop::< ?arg ...?
::tcl::mathop::<= ?arg ...?
::tcl::mathop::>= ?arg ...?
::tcl::mathop::> ?arg ...?
::tcl::mathop::eq ?arg ...?
::tcl::mathop::ne arg arg
.VS TIP461
::tcl::mathop::lt ?arg ...?
::tcl::mathop::le ?arg ...?
::tcl::mathop::gt ?arg ...?
::tcl::mathop::ge ?arg ...?
::tcl::mathop::in arg list
::tcl::mathop::ni arg list}
    }}
    {title "Subcommands" type table mono 1 content {
        {{eq} {eq ?arg ...?}}
        {{ne} {ne arg arg}}
        {{lt} {lt ?arg ...?}}
        {{le} {le ?arg ...?}}
        {{gt} {gt ?arg ...?}}
        {{ge} {ge ?arg ...?}}
        {{in} {in arg list}}
        {{ni} {ni arg list}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (16x in dieser Page)}
    }}
    {title "See also" type list content {
        {expr(n)}
        {mathfunc(n)}
        {namespace(n)}
    }}
    {title "Example" type code content {
        {namespace path {::tcl::mathop ::tcl::mathfunc}
# Compute the sum of some numbers
set sum [+ 1 2 3]
# Compute the average of a list
set list {1 2 3 4 5 6}
set mean [/ [+ {*}$list] [double [llength $list]]]
# Test for list membership
set gotIt [in 3 $list]
# Test to see if a value is within some defined range
set inRange [<= 1 $x 5]
# Test to see if a list is numerically sorted
set sorted [<= {*}$list]
# Test to see if a list is lexically sorted
set alphaList {a b c d e f}
set sorted [le {*}$alphaList]}
    }}
}
