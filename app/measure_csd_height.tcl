#!/usr/bin/env tclsh
# Schätzt die vertikale Inhaltshöhe pro .csd (gleiche Logik wie cheatsheet::_sectionHeight).
set scriptDir [file dirname [file normalize [info script]]]
foreach tmPath [list \
    [file normalize [file join $scriptDir ../lib/tm]] \
    [file normalize [file join $scriptDir ../lib/tm]] \
    [file normalize [file join $scriptDir ../lib/tm]] \
] {
    if {[file isdir $tmPath]} {
        tcl::tm::path add $tmPath
        break
    }
}
package require cheatsheet 0.1

proc loadCsd {path} {
    set f [open $path]
    set data [read $f]
    close $f
    return [string trim $data]
}

set csdDir [file join $scriptDir ../csdata/csd]
set files [lsort [glob -nocomplain -dir $csdDir *.csd]]

# Nutzbare Spaltenhöhe (y_max - y_start) ≈ 600 pt; halbe Seite ≈ 300 pt
set halfCol 300

puts [format "%-22s %6s  %s" "Datei" "H(pt)" "Hinweis"]
puts [string repeat - 60]
foreach f [lsort $files] {
    set path [file join $csdDir [file tail $f]]
    if {[catch {set d [loadCsd $path]} err]} {
        puts [format "%-22s %6s  FEHLER: %s" [file tail $f] "-" $err]
        continue
    }
    if {[catch {
        set sections [dict get $d sections]
        set total 0
        foreach section $sections {
            incr total [cheatsheet::_sectionHeight $section]
        }
    } err]} {
        puts [format "%-22s %6s  PARSE: %s" [file tail $f] "-" $err]
        continue
    }
    set flag [expr {$total < $halfCol ? "< HALB" : "ok"}]
    puts [format "%-22s %6d  %s" [file tail $f] $total $flag]
}
