# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "tclvars -- Cheat Sheet"
subtitle "Variables used by Tcl"
sections {
    {title "Synopsis" type code content {
    }}
    {title "Subcommands (1/2)" type table mono 1 content {
        {{ARITH} {ARITH code msg}}
        {{CHILDKILLED} {CHILDKILLED pid sigName msg}}
        {{CHILDSTATUS} {CHILDSTATUS pid code}}
        {{CHILDSUSP} {CHILDSUSP pid sigName msg}}
        {{NONE} {NONE}}
        {{POSIX} {POSIX errName msg}}
        {{TCL} {TCL ...}}
        {{byteOrder} {byteOrder}}
        {{debug} {debug}}
        {{engine} {engine}}
        {{machine} {machine}}
        {{os} {os}}
        {{osVersion} {osVersion}}
        {{pathSeparator} {pathSeparator}}
        {{platform} {platform}}
        {{pointerSize} {pointerSize}}
        {{user} {user}}
        {{wordSize} {wordSize}}
        {{auto_path} {auto_path}}
        {{env} {env}}
        {{errorCode} {errorCode}}
        {{errorInfo} {errorInfo}}
        {{tcl_library} {tcl_library}}
        {{tcl_patchLevel} {tcl_patchLevel}}
        {{tcl_pkgPath} {tcl_pkgPath}}
    }}
    {title "Subcommands (2/2)" type table mono 1 content {
        {{tcl_platform} {tcl_platform}}
        {{tcl_rcFileName} {tcl_rcFileName}}
        {{tcl_traceCompile} {tcl_traceCompile}}
        {{tcl_traceExec} {tcl_traceExec}}
        {{tcl_version} {tcl_version}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (13x in dieser Page)}
    }}
    {title "See also" type list content {
        {eval(n)}
        {library(n)}
        {tclsh(1)}
        {tkvars(n)}
        {wish(1)}
    }}
    {title "Example" type code content {
        {lappend ::auto_path [file join [pwd] "theLibDir"]}
        {}
        {array set arguments {-foo 0 -bar 0 -grill 0}
array set arguments $::argv
puts "foo is $arguments(-foo)"
puts "bar is $arguments(-bar)"
puts "grill is $arguments(-grill)"}
        {}
        {if {$::argv0 eq [info script]} {
    # running as: tclsh example.tcl
} else {
    package provide Example 1.0
}}
    }}
}
