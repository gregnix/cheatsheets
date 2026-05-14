# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "timerate -- Cheat Sheet"
subtitle "Calibrated performance measurements of script execution time"
sections {
    {title "Synopsis" type code content {
        {timerate script ?time? ?max-count?
timerate ?-direct? ?-overhead estimate? script ?time? ?max-count?
timerate ?-calibrate? ?-direct? script ?time? ?max-count?}
    }}
    {title "See also" type list content {
        {time(n)}
    }}
    {title "Example" type code content {
        {# calibrate
timerate -calibrate {}
# measure
timerate { for {set i 0} {$i<10} {incr i} {} } 5000}
        {}
        {# calibrate for overhead of variable operations
set i 0; timerate -calibrate {expr {$i<10}; incr i} 1000
# measure
timerate {
    for {set i 0} {$i<10} {incr i} {}
} 5000}
        {}
        {# calibrate
timerate -calibrate {}
# estimate overhead
set tm 0
set ovh [lindex [timerate -overhead 0 {
    incr tm [expr {24*60*60}]
}] 0]
# measure using estimated overhead
set tm 0
timerate -overhead $ovh {
    clock format $tm -format %H
    incr tm [expr {24*60*60}]; # overhead for this is ignored
} 5000}
    }}
}
