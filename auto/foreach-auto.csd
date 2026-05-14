# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "foreach -- Cheat Sheet"
subtitle "Iterate over all elements in one or more lists"
sections {
    {title "Synopsis" type code content {
        {foreach varname list body}
        {foreach varlist1 list1 ?varlist2 list2? ... body}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (6x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {for(n)}
        {while(n)}
        {break(n)}
        {continue(n)}
    }}
    {title "Example" type code content {
        {set values {1 3 5 7 2 4 6 8}  ;# Odd numbers first, for fun!
puts "ValuetSquaretCube"  ;# Neat-looking header
foreach x $values {     ;# Now loop and print...
    puts " $xt [expr {$x**2}]t [expr {$x**3}]"
}}
        {}
        {set x {}
foreach {i j} {a b c d e f} {
    lappend x $j $i
}
# The value of x is "b a d c f e"
# There are 3 iterations of the loop.}
        {}
        {set x {}
foreach i {a b c} j {d e f g} {
    lappend x $i $j
}
# The value of x is "a d b e c f {} g"
# There are 4 iterations of the loop.}
        {}
        {set x {}
foreach i {a b c} {j k} {d e f g} {
    lappend x $i $j $k
}
# The value of x is "a d e b f g c {} {}"
# There are 3 iterations of the loop.}
    }}
}
