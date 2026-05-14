# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "subst -- Cheat Sheet"
subtitle "Perform backslash, command, and variable substitutions"
sections {
    {title "Synopsis" type code content {
        {subst ?-nobackslashes? ?-nocommands? ?-novariables? string
subst ?-backslashes? ?-commands? ?-variables? string}
    }}
    {title "See also" type list content {
        {Tcl(n)}
        {eval(n)}
        {break(n)}
        {continue(n)}
    }}
    {title "Example" type code content {
        {set a 44
subst {xyz {$a}}}
        {}
        {set a "p) q (r"
subst {xyz {$a}}}
        {}
        {set a 44
subst -novariables {$a [format $a]}}
        {}
        {proc b {} {return c}
array set a {c c [b] tricky}
subst -nocommands {[b] $a([b])}}
        {}
        {subst {abc,[break],def}}
        {}
        {subst {abc,[continue;expr {1+2}],def}}
        {}
        {subst {abc,[return foo;expr {1+2}],def}}
        {}
        {subst {abc,[return -code 10 foo;expr {1+2}],def}}
    }}
}
