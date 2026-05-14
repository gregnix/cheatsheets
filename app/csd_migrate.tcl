#!/usr/bin/env tclsh
# csd_migrate.tcl -- Migrate .csd files to improved format
#
# Changes:
#   1. Table labels:  always {label}  (no need for {{multi word}})
#   2. hint/list:     {text}  instead of  "text"  (no substitution risk)
#   3. code:          ""  for empty lines  instead of  {}
#   4. Table mono:    section-level default, per-row only when different
#
# Usage:
#   tclsh app/csd_migrate.tcl           # migrate all csdata/csd/*.csd in-place
#   tclsh app/csd_migrate.tcl --dry     # preview only, no writes
#   tclsh app/csd_migrate.tcl pack.csd  # single file

fconfigure stdout -encoding utf-8
fconfigure stderr -encoding utf-8
set scriptDir [file dirname [file normalize [info script]]]
set csdDir    [file join $scriptDir ../csdata csd]

# ============================================================
# Quoting helpers
# ============================================================

proc csd_brace {s} {
    # Quote string in {braces} if safe (balanced braces, no leading whitespace issues).
    # Falls back to "quotes" with escaping.
    set test "\{$s\}"
    if {[string is list $test] && [llength $test] == 1} {
        return $test
    }
    # Use quotes
    set s [string map {\\ \\\\ \" \\\"} $s]
    return "\"$s\""
}

proc csd_quote_title {s} {
    # Titles always use "double quotes" for readability
    set s [string map {\" \\\"} $s]
    return "\"$s\""
}

# ============================================================
# Section majority mono  (for default selection)
# ============================================================

proc majority_mono {rows} {
    set n0 0; set n1 0
    foreach row $rows {
        set m [lindex $row 2]
        if {$m eq ""} { incr n0 ; continue }  ;# missing = treat as 0
        if {$m} { incr n1 } else { incr n0 }
    }
    return [expr {$n1 > $n0 ? 1 : 0}]
}

# ============================================================
# Section writer
# ============================================================

proc write_section {sec indent} {
    set title   [dict get $sec title]
    set type    [dict get $sec type]
    set content [dict get $sec content]
    set i       $indent
    set i2      "$indent    "

    set out "${i}\{title [csd_quote_title $title] type $type"

    switch -- $type {
        table {
            set defmono [majority_mono $content]
            append out " mono $defmono content \{\n"
            foreach row $content {
                set label [lindex $row 0]
                set value [lindex $row 1]
                set mono  [lindex $row 2]

                set ql [csd_brace $label]
                set qv [csd_brace $value]

                if {$mono eq $defmono || $mono eq ""} {
                    # use section default — omit mono
                    append out "${i2}\{${ql}[string repeat " " [expr {max(1, 20-[string length $ql])}]]${qv}\}\n"
                } else {
                    # explicit override
                    append out "${i2}\{${ql}[string repeat " " [expr {max(1, 20-[string length $ql])}]]${qv}  ${mono}\}\n"
                }
            }
            append out "${i}\}\}"
        }
        code {
            append out " content \{\n"
            foreach line $content {
                if {$line eq ""} {
                    append out "${i2}\"\"\n"
                } else {
                    append out "${i2}[csd_brace $line]\n"
                }
            }
            append out "${i}\}\}"
        }
        hint - list {
            append out " content \{\n"
            foreach item $content {
                append out "${i2}[csd_brace $item]\n"
            }
            append out "${i}\}\}"
        }
        default {
            # Unknown type — write as-is
            append out " content \{[dict get $sec content]\}\}"
        }
    }
    return $out
}

# ============================================================
# Document writer
# ============================================================

proc write_csd {data} {
    set title    [dict get $data title]
    set subtitle [dict get $data subtitle]
    set sections [dict get $data sections]

    set out "title    [csd_quote_title $title]\n"
    append out "subtitle [csd_quote_title $subtitle]\n"
    append out "sections \{\n"
    foreach sec $sections {
        append out [write_section $sec "    "]
        append out "\n"
    }
    append out "\}\n"
    return $out
}

# ============================================================
# File processing
# ============================================================

proc load_csd {path} {
    set fh [open $path r]; fconfigure $fh -encoding utf-8
    set raw [read $fh]; close $fh
    return [string trim $raw]
}

proc migrate_file {csdFile dry} {
    set raw  [load_csd $csdFile]
    set data $raw

    set new  [write_csd $data]

    if {$dry} {
        puts "\n--- [file tail $csdFile] ---"
        puts $new
        return 0
    }

    if {$new eq "$raw\n" || $new eq $raw} {
        puts "unchanged  [file tail $csdFile]"
        return 0
    }

    # Backup
    set bak "${csdFile}.bak"
    file copy -force $csdFile $bak

    set fh [open $csdFile w]; fconfigure $fh -encoding utf-8
    puts -nonewline $fh $new; close $fh
    puts "migrated   [file tail $csdFile]"
    return 1
}

# ============================================================
# Main
# ============================================================

set dry 0
set targets {}

foreach arg $argv {
    if {$arg eq "--dry"} { set dry 1 } \
    elseif {[file exists $arg]} { lappend targets $arg } \
    elseif {[file exists [file join $csdDir $arg]]} {
        lappend targets [file join $csdDir $arg]
    } else { puts stderr "Not found: $arg" }
}

if {[llength $targets] == 0} {
    set targets [lsort [glob -nocomplain -dir $csdDir *.csd]]
}
if {[llength $targets] == 0} { puts stderr "No .csd files found"; exit 1 }

set changed 0
set errors  0
foreach f $targets {
    if {[catch {migrate_file $f $dry} n]} {
        puts stderr "ERROR [file tail $f]: $n"
        incr errors
    } else {
        incr changed $n
    }
}

if {!$dry} {
    puts "\n$changed file(s) migrated, $errors error(s)"
}
