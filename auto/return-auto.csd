# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "return -- Cheat Sheet"
subtitle "Return from a procedure, or set return code of a script"
sections {
    {title "Synopsis" type code content {
        {return ?result?
return ?-code code? ?result?
return ?option value ...? ?result?}
    }}
    {title "See also" type list content {
        {break(n)}
        {catch(n)}
        {continue(n)}
        {dict(n)}
        {error(n)}
        {errorCode(n)}
        {errorInfo(n)}
        {proc(n)}
        {source(n)}
        {throw(n)}
        {try(n)}
    }}
    {title "Example" type code content {
        {proc printOneLine {} {
    puts "line 1"    ;# This line will be printed.
    return
    puts "line 2"    ;# This line will not be printed.
}}
        {}
        {proc returnX {} {return X}
puts [returnX]    ;# prints "X"}
        {}
        {proc factorial {n} {
    if {![string is integer $n] || ($n < 0)} {
        return -code error 
                "expected non-negative integer,
                but got "$n""
    }
    if {$n < 2} {
        return 1
    }
    set factor [factorial [expr {$n - 1}]]
    set product [expr {$n * $factor}]
    return $product
}}
        {}
        {proc myBreak {} {
    return -code break
}}
        {}
        {interp alias {} Break {} return -level 0 -code break}
        {}
        {proc doSomething {} {
    set resource [allocate]
    catch {
        # Long script of operations
        # that might raise an error
    } result options
    deallocate $resource
    return -options $options $result
}}
        {}
        {proc myReturn {args} {
    set result ""
    if {[llength $args] % 2} {
        set result [lindex $args end]
        set args [lrange $args 0 end-1]
    }
    set options [dict merge {-level 1} $args]
    dict incr options -level
    return -options $options $result
}}
    }}
}
