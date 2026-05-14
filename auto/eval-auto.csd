# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "eval -- Cheat Sheet"
subtitle "Evaluate a Tcl script"
sections {
    {title "Synopsis" type code content {
        {eval arg ?arg? ...}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (1x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {catch(n)}
        {concat(n)}
        {error(n)}
        {errorCode(n)}
        {errorInfo(n)}
        {interp(n)}
        {list(n)}
        {namespace(n)}
        {subst(n)}
        {uplevel(n)}
    }}
    {title "Example" type code content {
        {set script {
    puts "logging now"
    lappend $myCurrentLogVar
}
set myCurrentLogVar log1
# Set up a switch of logging variable part way through!
after 20000 set myCurrentLogVar log2
for {set i 0} {$i<10} {incr i} {
    # Introduce a random delay
    after [expr {int(5000 * rand())}]
    update    ;# Check for the asynch log switch
    eval $script $i [clock clicks]
}}
        {}
        {proc lprepend {varName args} {
    upvar 1 $varName var
    # Ensure that the variable exists and contains a list
    lappend var
    # Now we insert all the arguments in one go
    set var [eval [list linsert $var 0] $args]
}}
        {}
        {set var [linsert $var 0 {*}$args]}
        {}
        {set var [list {*}$args {*}$var]}
    }}
}
