#!/usr/bin/env tclsh
# simulate_columns.tcl -- Simuliert die _renderSection + render Logik
# ohne PDF-Rendering. Zeigt: wie viele Pages braucht eine .csd?

set scriptDir [file dirname [file normalize [info script]]]

# Konstanten aus cheatsheet-0.1.tm
array set C {
    y_start  60
    y_max    560
    col1_x   30
    col2_x   305
    col_w    260
    sec_h    20
    sep_h    8
    row_h    16
    code_h   12
}

# Section-Height-Logik (geklont aus cheatsheet-0.1.tm)
proc sectionHeight {section} {
    global C
    set type  [dict get $section type]
    set rows  [dict get $section content]
    set h $C(sec_h)
    switch $type {
        table {
            foreach row $rows {
                set value [lindex $row 1]
                set est [expr {max(1, int(ceil([string length $value] / 42.0)))}]
                incr h [expr {max($C(row_h), $est * 10 + 3)}]
            }
        }
        code {
            foreach line $rows {
                set est [expr {max(1, int(ceil([string length $line] / 48.0)))}]
                incr h [expr {max($C(code_h), $est * 10 + 2)}]
            }
        }
        list {
            foreach item $rows {
                set est [expr {max(1, int(ceil(([string length $item] + 2) / 40.0)))}]
                incr h [expr {max($C(row_h), $est * 10)}]
            }
        }
    }
    return [expr {$h + $C(sep_h)}]
}

# Simuliere mit ALTER render-Logik (24-iter Spinning)
proc simulateOld {sections} {
    global C
    set page 1
    set col $C(col1_x)
    set y   $C(y_start)
    set wasted 0
    foreach section $sections {
        set need [sectionHeight $section]
        # 24-iter loop
        for {set i 0} {$i < 24 && $y + $need > $C(y_max)} {incr i} {
            if {$col == $C(col1_x)} {
                set col $C(col2_x)
                set y $C(y_start)
            } else {
                incr page
                set col $C(col1_x)
                set y $C(y_start)
                incr wasted
            }
        }
        set y [expr {$y + $need}]
    }
    return [list pages $page wasted $wasted]
}

# Simuliere mit NEUER Logik (splittet Section ueber Spalten)
proc simulateNew {sections} {
    global C
    set page 1
    set col $C(col1_x)
    set y   $C(y_start)

    foreach section $sections {
        set need [sectionHeight $section]
        set minNeed [expr {min($need, $C(sec_h) + 40)}]
        if {$y + $minNeed > $C(y_max)} {
            # Spalte/Page advance
            if {$col == $C(col1_x)} {
                set col $C(col2_x); set y $C(y_start)
            } else {
                incr page; set col $C(col1_x); set y $C(y_start)
            }
        }
        # Section title
        incr y $C(sec_h)
        # Rows mit Splitting
        set type [dict get $section type]
        foreach row [dict get $section content] {
            set rowH 0
            switch $type {
                table {
                    set value [lindex $row 1]
                    set est [expr {max(1, int(ceil([string length $value] / 42.0)))}]
                    set rowH [expr {max($C(row_h), $est * 10 + 3)}]
                }
                code {
                    set est [expr {max(1, int(ceil([string length $row] / 48.0)))}]
                    set rowH [expr {max($C(code_h), $est * 10 + 2)}]
                }
                list {
                    set est [expr {max(1, int(ceil(([string length $row] + 2) / 40.0)))}]
                    set rowH [expr {max($C(row_h), $est * 10)}]
                }
            }
            if {$y + $rowH > $C(y_max)} {
                if {$col == $C(col1_x)} {
                    set col $C(col2_x); set y $C(y_start)
                } else {
                    incr page; set col $C(col1_x); set y $C(y_start)
                }
                # Section title repeat (cont.)
                incr y $C(sec_h)
            }
            incr y $rowH
        }
        incr y $C(sep_h)
    }
    return [list pages $page]
}

# CLI
if {$argc < 1} {
    puts "Usage: $argv0 path/to/file.csd"
    exit 1
}

set fh [open [lindex $argv 0] r]
set data [read $fh]
close $fh
set sections [dict get $data sections]

puts "=== [file tail [lindex $argv 0]] -- [llength $sections] Sections ==="
foreach section $sections {
    set title [dict get $section title]
    set type [dict get $section type]
    set rows [dict get $section content]
    set h [sectionHeight $section]
    puts [format "  %-30s %-7s %3d rows  H=%4d pt" $title $type [llength $rows] $h]
}
puts ""
puts "ALT (24-iter):  [simulateOld $sections]"
puts "NEU (splitting): [simulateNew $sections]"
