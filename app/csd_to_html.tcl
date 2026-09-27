#!/usr/bin/env tclsh
# csd_to_html.tcl -- convert .csd cheatsheet files to standalone HTML
#
# Seit 2026-05-13 Adapter zu docir::tilehtml. Der Renderer wohnt in
# docir/lib/tm/docir/tilehtml-0.1.tm, CSDs werden via
# docir::csdSource auf Sheets gebracht und an docir::tilehtml::renderSheets
# weitergereicht.
#
# Output: csdata/html/<base>.html plus index.html
# Themes ueber --theme (default light). Spaltenzahl ueber --columns
# (default 2). Beides Optionen die der frueher hardcodierte Renderer
# nicht hatte -- jetzt kostenlos verfuegbar.
#
# Usage:
#   tclsh app/csd_to_html.tcl                  # all .csd in csdata/csd/
#   tclsh app/csd_to_html.tcl pack.csd         # single file
#   tclsh app/csd_to_html.tcl path/to/dir      # all .csd in directory
#   tclsh app/csd_to_html.tcl --index          # only regenerate index.html
#   tclsh app/csd_to_html.tcl --help           # zeige Optionen
#
# Optionen:
#   --theme NAME    light (default), dark, auto, solarized, sepia
#   --columns N     1-4 (default 2)
#   --outdir DIR    Output-Verzeichnis (default csdata/html)

set scriptDir [file dirname [file normalize [info script]]]

proc usage {} {
    puts stderr "Aufruf: tclsh csd_to_html.tcl \[--theme T\] \[--columns N\] \[--outdir DIR\] \[--index\] \[files...\]"
    puts stderr ""
    puts stderr "Konvertiert .csd-Cheatsheets zu standalone HTML via docir::tilehtml."
    puts stderr ""
    puts stderr "Optionen:"
    puts stderr "  --theme NAME    light (default), dark, auto, solarized, sepia"
    puts stderr "  --columns N     1..4 Spalten (default 2)"
    puts stderr "  --outdir DIR    Output-Dir (default csdata/html relativ zum app/)"
    puts stderr "  --index         nur index.html neu generieren"
    puts stderr "  --help          diese Hilfe"
    exit 1
}

# Args parsen -- vor package require, damit --help auch ohne docir geht
set opts(theme)   light
set opts(columns) 2
set opts(outdir)  [file join $scriptDir ../out/html]
set indexOnly     0
set filesArgs     {}

set i 0
while {$i < $argc} {
    set a [lindex $argv $i]
    switch -- $a {
        --help    { usage }
        --index   { set indexOnly 1; incr i }
        --theme   { set opts(theme)   [lindex $argv [incr i]]; incr i }
        --columns { set opts(columns) [lindex $argv [incr i]]; incr i }
        --outdir  { set opts(outdir)  [lindex $argv [incr i]]; incr i }
        default {
            lappend filesArgs $a
            incr i
        }
    }
}

# csdload reicht fuer --index, docir-Stack nur fuer Render
source [file join $scriptDir ../lib csdload.tcl]

# ============================================================
# Konverter (Adapter)
# ============================================================

proc csd_to_html_file {csdFile htmlFile theme columns} {
    set data [::csdload::load $csdFile]
    set verr [::csdload::validate $data]
    if {$verr ne ""} {
        error "Invalid CSD: $verr"
    }
    set sheets [::docir::csd::toSheets $data]
    return [::docir::tilehtml::renderSheets $sheets $htmlFile \
        -theme $theme -columns $columns]
}

# ============================================================
# Index-Generator (eigenstaendig, kein docir-Bezug)
# ============================================================

proc h {text} {
    return [string map {& &amp; < &lt; > &gt; \" &quot;} $text]
}

proc generate_index_html {htmlDir} {
    set htmlFiles [lsort [glob -nocomplain -dir $htmlDir *.html]]
    set htmlFiles [lsearch -all -inline -not $htmlFiles "${htmlDir}/index.html"]

    set out "<!DOCTYPE html>\n<html lang=\"de\"><head>\n"
    append out "<meta charset=\"UTF-8\">\n"
    append out "<title>Cheatsheet Index</title>\n"
    append out "<style>body{font-family:Helvetica,sans-serif;font-size:13px;padding:20px;max-width:600px}"
    append out "h1{font-size:18px;margin-bottom:12px;color:#1a3380}"
    append out "ul{padding-left:20px} li{margin-bottom:5px}"
    append out "a{color:#1a3380;text-decoration:none} a:hover{text-decoration:underline}"
    append out "</style></head><body>\n"
    append out "<h1>Cheatsheet Index</h1>\n<ul>\n"

    foreach htmlFile $htmlFiles {
        set base  [file rootname [file tail $htmlFile]]
        set f [open $htmlFile r]
        fconfigure $f -encoding utf-8
        set content [read $f]
        close $f
        set title $base
        if {[regexp {<title>([^<]+)</title>} $content -> t]} {
            set title $t
        }
        append out "<li><a href=\"[h $base].html\">[h $title]</a></li>\n"
    }
    append out "</ul>\n</body></html>\n"

    set outFile [file join $htmlDir index.html]
    set f [open $outFile w]
    fconfigure $f -encoding utf-8
    puts -nonewline $f $out
    close $f
    return $outFile
}

# ============================================================
# Main
# ============================================================

set htmlDir $opts(outdir)
file mkdir $htmlDir

if {$indexOnly} {
    puts [file tail [generate_index_html $htmlDir]]
    exit 0
}

# Erst jetzt die docir-Module laden -- so dass --index ohne docir laeuft
set wsRoot [file dirname [file dirname $scriptDir]]
foreach d [list \
        [file join $wsRoot docir lib tm] \
        [file join $wsRoot pdf4tcllib lib]] {
    if {[file isdirectory $d]} {
        catch {tcl::tm::path remove $d}
        tcl::tm::path add $d
    }
}
package require docir
package require docir::csdSource
package require docir::tilehtml

# Default-CSD-Quelle
set csdDir [file join $scriptDir ../csdata csd]

# Files sammeln
if {[llength $filesArgs] > 0} {
    set csdFiles {}
    foreach arg $filesArgs {
        if {[file isdirectory $arg]} {
            foreach f [lsort [glob -nocomplain -dir $arg *.csd]] {
                lappend csdFiles $f
            }
        } elseif {[file exists $arg]} {
            lappend csdFiles $arg
        } elseif {[file exists [file join $csdDir $arg]]} {
            lappend csdFiles [file join $csdDir $arg]
        } else {
            puts stderr "Not found: $arg"
        }
    }
} else {
    set csdFiles [lsort [glob -nocomplain -dir $csdDir *.csd]]
}

if {[llength $csdFiles] == 0} {
    puts stderr "No .csd files found"
    exit 1
}

set ok 0; set err 0
foreach csdFile $csdFiles {
    set base     [file rootname [file tail $csdFile]]
    set htmlFile [file join $htmlDir ${base}.html]
    if {[catch {csd_to_html_file $csdFile $htmlFile $opts(theme) $opts(columns)} result]} {
        puts stderr "ERROR ${base}: $result"
        incr err
    } else {
        puts [file tail $result]
        incr ok
    }
}

if {$ok > 0} {
    catch {puts [file tail [generate_index_html $htmlDir]]}
}
puts "\n$ok file(s) -> $htmlDir"
if {$err > 0} { exit 1 }
exit 0
