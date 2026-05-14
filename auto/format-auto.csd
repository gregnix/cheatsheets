# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "format -- Cheat Sheet"
subtitle "Format a string in the style of sprintf"
sections {
    {title "Synopsis" type code content {
        {format formatString ?arg arg? ...}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (1x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {scan(n)}
        {sprintf(3)}
        {string(n)}
    }}
    {title "Example" type code content {
        {set value 120
set char [format %c $value]}
        {}
        {set us [lindex [time $someTclCode] 0]
puts [format "%.2f seconds to execute" [expr {$us / 1e6}]]}
        {}
        {# Each color-component should be in range (0..255)
set color [format "#%02x%02x%02x" $r $g $b]}
        {}
        {set fmt1 "Today, %d shares in %s were bought at $%.2f each"
puts [format $fmt1 123 "Global BigCorp" 19.37]
set fmt2 "Bought %2$s equity ($%3$.2f x %1$d) today"
puts [format $fmt2 123 "Global BigCorp" 19.37]}
        {}
        {# Set up the column widths
set w1 5
set w2 10
# Make a nice header (with separator) for the table first
set sep +-[string repeat - $w1]-+-[string repeat - $w2]-+
puts $sep
puts [format "| %-*s | %-*s |" $w1 "Index" $w2 "Power"]
puts $sep
# Print the contents of the table
set p 1
for {set i 0} {$i<=20} {incr i} {
    puts [format "| %*d | %*ld |" $w1 $i $w2 $p]
    set p [expr {wide($p) * 3}]
}
# Finish off by printing the separator again
puts $sep}
    }}
}
