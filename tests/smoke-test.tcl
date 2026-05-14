#!/usr/bin/env tclsh
# tests/smoke-test.tcl
#
# Smoke-Test fuer cheatsheets-Repo:
#   1. Alle .csd-Dateien in csdata/csd/ und auto/ lassen sich parsen
#      (Tcl-Syntax + csdload::validate).
#   2. Eine Stichprobe wird durch den HTML-Renderer geschickt
#      (kein pdf4tcl noetig).
#
# Exit-Code: 0 wenn alles OK, 1 bei Fehlern.
#
# Aufruf:
#   tclsh tests/smoke-test.tcl

set scriptDir [file dirname [file normalize [info script]]]
set repoDir   [file dirname $scriptDir]

source [file join $repoDir lib csdload.tcl]

set totalChecked 0
set totalFailed  0
set failedFiles  [list]

proc check {label path} {
    global totalChecked totalFailed failedFiles
    incr totalChecked
    if {[catch {::csdload::load $path} data]} {
        incr totalFailed
        lappend failedFiles "$label: parse: $data"
        return 0
    }
    set verr [::csdload::validate $data]
    if {$verr ne ""} {
        incr totalFailed
        lappend failedFiles "$label: validate: $verr"
        return 0
    }
    return 1
}

# ---- 1. Parse-Check fuer alle .csd ----
puts "== Parse-Check =="
foreach dir [list \
    [file join $repoDir csdata csd] \
    [file join $repoDir auto] \
] {
    if {![file isdir $dir]} {
        puts "  (skip, fehlt: $dir)"
        continue
    }
    set files [lsort [glob -nocomplain -dir $dir *.csd]]
    set n     [llength $files]
    set sub   [file tail $dir]
    set failBefore $totalFailed
    foreach f $files {
        check "$sub/[file tail $f]" $f
    }
    set failed [expr {$totalFailed - $failBefore}]
    puts "  $sub/: $n files, [expr {$n - $failed}] OK, $failed failed"
}

# ---- 2. HTML-Render fuer eine Auswahl ----
puts ""
puts "== HTML-Render (Stichprobe) =="
set htmlTool [file join $repoDir app csd_to_html.tcl]
if {![file exists $htmlTool]} {
    puts "  (skip, csd_to_html.tcl nicht gefunden)"
} else {
    set samples [list]
    foreach name {pack.csd canvas-pdf-export.csd} {
        set p [file join $repoDir csdata csd $name]
        if {[file exists $p]} { lappend samples $p }
    }
    if {[file isdir [file join $repoDir auto]]} {
        # Eine auto-Datei als Test
        foreach name {canvas-auto.csd spinbox-auto.csd} {
            set p [file join $repoDir auto $name]
            if {[file exists $p]} { lappend samples $p; break }
        }
    }
    if {[llength $samples] == 0} {
        puts "  (skip, keine Sample-Files verfuegbar)"
    } else {
        # Temp-Outdir
        set tmpDir [file join /tmp cs-smoke-html.[pid]]
        file mkdir $tmpDir
        foreach s $samples {
            incr totalChecked
            set base [file rootname [file tail $s]]
            if {[catch {
                exec tclsh $htmlTool --outdir $tmpDir $s 2>@1
            } out]} {
                # csd_to_html.tcl hat kein --outdir; rufen wir direkt auf
                if {[catch {
                    exec tclsh $htmlTool $s 2>@1
                } out2]} {
                    incr totalFailed
                    lappend failedFiles "render $base: $out2"
                    continue
                }
            }
            # Erfolg
            puts "  OK: $base"
        }
        # Cleanup
        catch {file delete -force $tmpDir}
    }
}

# ---- Resultat ----
puts ""
puts "== Resultat =="
puts "Total checked: $totalChecked"
puts "Failed:        $totalFailed"
if {$totalFailed > 0} {
    puts ""
    puts "Fehler-Details:"
    foreach msg $failedFiles {
        puts "  $msg"
    }
    exit 1
}
puts "OK"
exit 0
