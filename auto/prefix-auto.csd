# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "prefix -- Cheat Sheet"
subtitle "Facilities for prefix matching"
sections {
    {title "Synopsis" type code content {
        {::tcl::prefix all table string
::tcl::prefix longest table string
::tcl::prefix match ?option ...? table string}
    }}
    {title "See also" type list content {
        {lsearch(n)}
        {namespace(n)}
        {string(n)}
        {Tcl_GetIndexFromObj(3)}
    }}
    {title "Example" type code content {
        {namespace import ::tcl::prefix
prefix match {apa bepa cepa} apa
     → apa
prefix match {apa bepa cepa} a
     → apa
prefix match -exact {apa bepa cepa} a
     → bad option "a": must be apa, bepa, or cepa
prefix match -message "switch" {apa ada bepa cepa} a
     → ambiguous switch "a": must be apa, ada, bepa, or cepa
prefix longest {fblocked fconfigure fcopy file fileevent flush} fc
     → fco
prefix all {fblocked fconfigure fcopy file fileevent flush} fc
     → fconfigure fcopy}
        {}
        {array set opts {-apa 1 -bepa "" -cepa 0}
foreach {arg val} $args {
    set opts([prefix match {-apa -bepa -cepa} $arg]) $val
}}
        {}
        {switch [prefix match {apa bepa cepa} $arg] {
    apa  { }
    bepa { }
    cepa { }
}}
    }}
}
