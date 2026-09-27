#!/usr/bin/env tclsh
# csd_to_pdf.tcl -- Erzeugt 2-spaltige Cheat-Sheet PDFs aus .csd Dateien
#
# Layout-Engine: lib/tm/cheatsheet-0.1.tm  (verwendet pdf4tcl)
#
# Aufruf:
#   tclsh app/csd_to_pdf.tcl                     # alle aus csdata/csd/ -> out/pdf/
#   tclsh app/csd_to_pdf.tcl file.csd            # einzelne Datei (Pfad oder in csdata/csd/)
#   tclsh app/csd_to_pdf.tcl auto/               # ganzes Verzeichnis durchlaufen
#   tclsh app/csd_to_pdf.tcl --outdir /tmp/pdf   # Ausgabe-Verzeichnis ueberschreiben
#   tclsh app/csd_to_pdf.tcl --theme dark pack.csd
#
# Beispiele:
#   tclsh app/csd_to_pdf.tcl pack.csd
#   tclsh app/csd_to_pdf.tcl csdata/csd/pack.csd auto/canvas-auto.csd
#   tclsh app/csd_to_pdf.tcl auto/               # alle Auto-Cheatsheets
#
# Ausgabe-Default: ../out/pdf/<name>.pdf
#
# Fehler beim Rendern werden gezaehlt, Exit-Code != 0 wenn >0 Fehler.

set scriptDir [file dirname [file normalize [info script]]]
set tmDir [file normalize [file join $scriptDir ../lib/tm]]
if {[file isdir $tmDir]} {
    tcl::tm::path add $tmDir
}
# Sibling trees in this workspace beat an installed copy of the same version.
set wsRoot [file dirname [file dirname $scriptDir]]
foreach d [list \
        [file join $wsRoot docir lib tm] \
        [file join $wsRoot pdf4tcllib lib]] {
    if {[file isdirectory $d]} {
        catch {tcl::tm::path remove $d}
        tcl::tm::path add $d
    }
}
set pdf4pkg [file join $wsRoot pdf4tcl pkg]
if {[file isdirectory $pdf4pkg] && $pdf4pkg ni $::auto_path} {
    lappend ::auto_path $pdf4pkg
}

source [file join $scriptDir ../lib csdload.tcl]

package require pdf4tcl 0.9
# Installed pdf4tcl prepends its own docir. Source the workspace tilepdf
# so -theme/-lang/-tagged match this tree (same version number 0.1).
set tilepdfTm [file join $wsRoot docir lib tm docir tilepdf-0.1.tm]
if {[file isfile $tilepdfTm]} {
    catch {package forget docir::tilepdf}
    source -encoding utf-8 $tilepdfTm
}
package require cheatsheet 0.1

# ============================================================
# Argument-Parsing
# ============================================================

set csdDir   [file join $scriptDir ../csdata csd]
set outDir   [file normalize [file join $scriptDir ../out pdf]]
set theme    light
set lang     de-DE
set inputs   [list]

set i 0
while {$i < $argc} {
    set a [lindex $argv $i]
    switch -glob -- $a {
        --outdir {
            incr i
            set outDir [lindex $argv $i]
        }
        --theme {
            incr i
            set theme [lindex $argv $i]
        }
        --lang {
            incr i
            set lang [lindex $argv $i]
        }
        --help - -h {
            puts "Usage: tclsh csd_to_pdf.tcl ?--outdir DIR? ?--theme light|dark? ?--lang TAG? ?file_or_dir ...?"
            puts "Examples:"
            puts "  tclsh csd_to_pdf.tcl                      # alle in csdata/csd/"
            puts "  tclsh csd_to_pdf.tcl pack.csd             # eine Datei"
            puts "  tclsh csd_to_pdf.tcl --theme dark auto/"
            exit 0
        }
        default {
            lappend inputs $a
        }
    }
    incr i
}

file mkdir $outDir

# ============================================================
# Datei-Sammlung
# ============================================================

# loadCsd: liest .csd-Datei und gibt das Daten-Dict zurueck
proc loadCsd {path} {
    return [::csdload::load $path]
}

set csdFiles [list]

if {[llength $inputs] == 0} {
    # Default: alle aus csdata/csd/
    set csdFiles [lsort [glob -nocomplain -dir $csdDir *.csd]]
} else {
    foreach in $inputs {
        if {[file isdirectory $in]} {
            foreach f [lsort [glob -nocomplain -dir $in *.csd]] {
                lappend csdFiles $f
            }
        } elseif {[file exists $in]} {
            lappend csdFiles $in
        } elseif {[file exists [file join $csdDir $in]]} {
            lappend csdFiles [file join $csdDir $in]
        } else {
            puts stderr "WARN: not found: $in"
        }
    }
}

if {[llength $csdFiles] == 0} {
    puts stderr "FEHLER: Keine .csd Dateien gefunden"
    exit 1
}

# ============================================================
# Rendern
# ============================================================

set ok 0
set err 0

foreach csdFile $csdFiles {
    set base    [file rootname [file tail $csdFile]]
    set outFile [file join $outDir ${base}.pdf]

    if {[catch {
        set data [loadCsd $csdFile]
        set verr [::csdload::validate $data]
        if {$verr ne ""} {
            error "invalid CSD: $verr"
        }
        cheatsheet::fromDict $outFile $data -theme $theme -lang $lang
    } msg]} {
        puts stderr "FEHLER [file tail $csdFile]: $msg"
        incr err
    } else {
        puts "  [file tail $outFile]"
        incr ok
    }
}

puts "\n$ok PDF(s) in: $outDir"
if {$err > 0} {
    puts stderr "$err Fehler."
    exit 1
}
