# -*- coding: utf-8 -*-
#!/usr/bin/env wish
# csd_editor.tcl -- GUI editor for .csd cheatsheet files
#
# Usage:
#   wish app/csd_editor.tcl
#   wish app/csd_editor.tcl mysheet.csd
#
# Requires: Tk 8.6+.  No external dependencies.

package require Tk 8.6
encoding system utf-8

namespace eval ::ed {
    variable scriptDir [file dirname [file normalize [info script]]]
    variable csdDir    [file normalize [file join $scriptDir ../csdata csd]]
    variable outDir    [file normalize [file join $scriptDir ../out]]

    variable currentFile ""
    variable dirty       0
    variable secIdx      -1          ;# currently selected section index
    variable tmpType     table       ;# type radio variable

    # Document model: Tcl dict  {title "" subtitle "" sections {}}
    variable doc [dict create title "" subtitle "" sections {}]
}

# ============================================================
# CSD write
# ============================================================

proc ::ed::csdBrace {s} {
    set depth 0
    foreach c [split $s ""] {
        if {$c eq "\{"} { incr depth } \
        elseif {$c eq "\}"} { incr depth -1 }
        if {$depth < 0} break
    }
    if {$depth == 0} { return "\{$s\}" }
    return "\"[string map {\\ \\\\ \" \\\"} $s]\""
}

proc ::ed::docToCsd {doc} {
    set ob \{  ;# open  brace
    set cb \}  ;# close brace
    set title    [dict get $doc title]
    set subtitle [dict get $doc subtitle]
    set sections [dict get $doc sections]

    set out "title    [csdBrace $title]\n"
    append out "subtitle [csdBrace $subtitle]\n"
    append out "sections ${ob}\n"

    foreach sec $sections {
        set stitle [dict get $sec title]
        set stype  [dict get $sec type]
        set scont  [dict get $sec content]

        append out "    ${ob}title [csdBrace $stitle]  type $stype"

        switch -- $stype {
            table {
                set dm [dict get $sec mono]
                append out "  mono $dm  content ${ob}\n"
                foreach row $scont {
                    set l  [lindex $row 0]
                    set v  [lindex $row 1]
                    set m  [lindex $row 2]
                    set ql [csdBrace $l]
                    set qv [csdBrace $v]
                    set pad [string repeat " " [expr {max(1,18-[string length $ql])}]]
                    if {$m eq $dm || $m eq ""} {
                        append out "        ${ob}${ql}${pad}${qv}${cb}\n"
                    } else {
                        append out "        ${ob}${ql}${pad}${qv}  $m${cb}\n"
                    }
                }
                append out "    ${cb}${cb}"
            }
            code {
                append out "  content ${ob}\n"
                foreach line $scont {
                    if {$line eq ""} {
                        append out "        \"\"\n"
                    } else {
                        append out "        [csdBrace $line]\n"
                    }
                }
                append out "    ${cb}${cb}"
            }
            hint - list {
                append out "  content ${ob}\n"
                foreach item $scont {
                    append out "        [csdBrace $item]\n"
                }
                append out "    ${cb}${cb}"
            }
        }
        append out "\n"
    }
    append out "${cb}\n"
    return $out
}

# ============================================================
# File I/O
# ============================================================

proc ::ed::loadFile {path} {
    variable doc
    variable currentFile
    variable dirty
    variable secIdx
    set fh [open $path r]; fconfigure $fh -encoding utf-8
    set raw [string trim [read $fh]]; close $fh
    if {[catch {dict get $raw title} err]} {
        tk_messageBox -icon error -message "Ungueltige CSD-Datei:\n$err"
        return
    }
    # Normalize sections: ensure each table section has mono key
    set secs {}
    foreach sec [dict get $raw sections] {
        if {[dict get $sec type] eq "table" && ![dict exists $sec mono]} {
            dict set sec mono 0
        }
        lappend secs $sec
    }
    dict set raw sections $secs
    set doc         $raw
    set currentFile $path
    set dirty       0
    set secIdx      -1
    uiRefreshAll
    wm title . "CSD Editor - [file tail $path]"
    status "Geladen: [file tail $path]"
}

proc ::ed::saveFile {{path ""}} {
    variable doc
    variable currentFile
    variable dirty
    syncFromEditors
    if {$path eq "" && $currentFile eq ""} {
        set idir [expr {[file isdirectory $::ed::csdDir] ? $::ed::csdDir : [pwd]}]
        set path [tk_getSaveFile \
            -initialdir $idir \
            -defaultextension .csd \
            -filetypes {{{CSD} {.csd}} {{Alle} *}}]
        if {$path eq ""} return
    } elseif {$path eq ""} {
        set path $currentFile
    }
    set fh [open $path w]; fconfigure $fh -encoding utf-8
    puts -nonewline $fh [docToCsd $doc]; close $fh
    set currentFile $path
    set dirty       0
    wm title . "CSD Editor - [file tail $path]"
    status "Gespeichert: [file tail $path]"
}

proc ::ed::newDoc {} {
    variable doc
    variable currentFile
    variable dirty
    variable secIdx
    if {$dirty && ![confirmDiscard]} return
    set doc [dict create title "" subtitle "" sections {}]
    set currentFile ""
    set dirty       0
    set secIdx      -1
    uiRefreshAll
    wm title . "CSD Editor - neu"
    status "Neues Dokument"
}

proc ::ed::confirmDiscard {} {
    if {!$::ed::dirty} { return 1 }
    set r [tk_messageBox -icon question -type yesno \
        -message "Ungespeicherte Aenderungen verwerfen?"]
    return [expr {$r eq "yes"}]
}

proc ::ed::status {msg} {
    .status configure -text $msg
}

# ============================================================
# Build HTML / PDF
# ============================================================

proc ::ed::buildHtml {} {
    variable scriptDir
    variable currentFile
    syncFromEditors
    if {$currentFile eq ""} {
        tk_messageBox -icon info -message "Bitte erst speichern."
        return
    }
    set maker [file join $scriptDir csd_to_html.tcl]
    if {![file exists $maker]} {
        tk_messageBox -icon error -message "csd_to_html.tcl nicht gefunden."
        return
    }
    set exe [info nameofexecutable]
    set tclsh [expr {[file tail $exe] eq "wish" ? "tclsh" : $exe}]
    if {[catch {exec $tclsh $maker [file tail $currentFile]} err]} {
        tk_messageBox -icon error -title HTML -message "Fehler:\n$err"
    } else {
        set base  [file rootname [file tail $currentFile]]
        set html  [file join $scriptDir ../out html ${base}.html]
        catch {exec xdg-open $html &}
        status "HTML geoeffnet: ${base}.html"
    }
}

proc ::ed::buildPdf {} {
    variable scriptDir
    variable outDir
    variable currentFile
    syncFromEditors
    if {$currentFile eq ""} {
        tk_messageBox -icon info -message "Bitte erst speichern."
        return
    }
    set maker [file join $scriptDir csd_to_pdf.tcl]
    if {![file exists $maker]} {
        tk_messageBox -icon error -message "make_cheatsheets.tcl nicht gefunden."
        return
    }
    set exe [info nameofexecutable]
    set tclsh [expr {[file tail $exe] eq "wish" ? "tclsh" : $exe}]
    file mkdir $outDir
    if {[catch {exec $tclsh $maker $outDir [file tail $currentFile]} err]} {
        tk_messageBox -icon error -title PDF -message "Fehler:\n$err"
    } else {
        set base [file rootname [file tail $currentFile]]
        set pdf  [file join $outDir ${base}.pdf]
        catch {exec xdg-open $pdf &}
        status "PDF geoeffnet: ${base}.pdf"
    }
}

# ============================================================
# Section list sync
# ============================================================

proc ::ed::uiRefreshAll {} {
    variable doc
    variable secIdx
    # Header
    .meta.title delete 0 end
    .meta.title insert 0 [dict get $doc title]
    .meta.sub   delete 0 end
    .meta.sub   insert 0 [dict get $doc subtitle]
    # Section list
    .sec.lb delete 0 end
    foreach sec [dict get $doc sections] {
        if {[catch {
            set t    [dict get $sec type]
            set icon [dict get {table T code C hint H list L} $t]
            set stit [dict get $sec title]
            .sec.lb insert end "$icon  $stit"
        } err]} {
            .sec.lb insert end "!ERR: $err"
        }
    }
    if {$secIdx >= 0 && $secIdx < [llength [dict get $doc sections]]} {
        .sec.lb selection set $secIdx
        .sec.lb see $secIdx
    } else {
        set secIdx -1
    }
    uiShowSectionEditor
}

proc ::ed::syncFromEditors {} {
    variable doc
    variable secIdx
    # sync title/subtitle
    dict set doc title    [.meta.title get]
    dict set doc subtitle [.meta.sub get]
    if {$secIdx < 0} return
    set secs [dict get $doc sections]
    set sec  [lindex $secs $secIdx]
    # sync section title
    if {![winfo exists .ed.title]} return
    dict set sec title [.ed.title get]
    # sync type
    dict set sec type $::ed::tmpType
    # sync content
    switch -- $::ed::tmpType {
        table {
            set rows {}
            set dm [expr {$::ed::tmpSecMono}]
            dict set sec mono $dm
            foreach item [.ed.tv children {}] {
                set vals [.ed.tv item $item -values]
                set l [lindex $vals 0]
                set v [lindex $vals 1]
                set m [lindex $vals 2]
                lappend rows [list $l $v $m]
            }
            dict set sec content $rows
        }
        code {
            set lines [split [string trimright [.ed.txt get 1.0 end] "\n"] "\n"]
            dict set sec content $lines
        }
        hint - list {
            set lines [split [string trimright [.ed.txt get 1.0 end] "\n"] "\n"]
            dict set sec content $lines
        }
    }
    lset secs $secIdx $sec
    dict set doc sections $secs
    set ::ed::dirty 1
}

# ============================================================
# Section editor
# ============================================================

proc ::ed::uiShowSectionEditor {} {
    variable doc
    variable secIdx
    variable tmpType
    foreach w [winfo children .ed] { destroy $w }
    if {$secIdx < 0} {
        label .ed.empty -text "Keine Section ausgewaehlt.\n\"Section +\" zum Anlegen." \
            -foreground #888 -justify center
        pack .ed.empty -expand 1
        return
    }
    set secs [dict get $doc sections]
    set sec  [lindex $secs $secIdx]
    set type [dict get $sec type]
    set tmpType $type

    # Section title
    frame .ed.hf
    label .ed.hf.l -text "Titel:" -width 8 -anchor w
    entry .ed.hf.e -width 60
    .ed.hf.e insert 0 [dict get $sec title]
    pack  .ed.hf.l .ed.hf.e -side left -padx 2
    pack  .ed.hf -fill x -pady 4 -padx 4

    # Type selector
    frame .ed.tf
    label .ed.tf.l -text "Typ:" -width 8 -anchor w
    foreach t {table code hint list} {
        ttk::radiobutton .ed.tf.$t -text $t -value $t \
            -variable ::ed::tmpType \
            -command [list ::ed::onChangeType $t]
        pack .ed.tf.$t -in .ed.tf -side left -padx 4
    }
    pack .ed.tf -fill x -padx 4

    # Rename .ed.hf.e shortcut
    rename .ed.hf.e {}
    entry .ed.title -width 60
    .ed.title insert 0 [dict get $sec title]
    destroy .ed.hf
    frame .ed.hf
    label .ed.hf.l -text "Titel:" -width 8 -anchor w
    pack .ed.hf.l .ed.title -in .ed.hf -side left -padx 2
    pack .ed.hf -fill x -pady 4 -padx 4

    ttk::separator .ed.sep1 -orient horizontal
    pack .ed.sep1 -fill x -padx 4 -pady 2

    switch -- $type {
        table { uiBuildTableEditor $sec }
        code  { uiBuildTextEditor  $sec "Code-Zeilen (eine pro Zeile):" }
        hint  { uiBuildTextEditor  $sec "Hinweise (eine pro Zeile):" }
        list  { uiBuildTextEditor  $sec "Listeneintraege (eine pro Zeile):" }
    }
}

proc ::ed::onChangeType {newtype} {
    syncFromEditors
    set secs [dict get $::ed::doc sections]
    set sec  [lindex $secs $::ed::secIdx]
    set old  [dict get $sec type]
    if {$newtype eq $old} return
    dict set sec type $newtype
    switch -- $newtype {
        table { dict set sec content {}; dict set sec mono 0 }
        code - hint - list { dict set sec content {}; catch {dict unset sec mono} }
    }
    lset secs $::ed::secIdx $sec
    dict set ::ed::doc sections $secs
    uiShowSectionEditor
}

# ----- Table editor -----

proc ::ed::uiBuildTableEditor {sec} {
    set dm [expr {[dict exists $sec mono] ? [dict get $sec mono] : 0}]
    set ::ed::tmpSecMono $dm

    # mono default
    frame .ed.monof
    label .ed.monof.l -text "Default mono:" -anchor w
    ttk::radiobutton .ed.monof.r0 -text "0 (Helvetica)" -value 0 \
        -variable ::ed::tmpSecMono
    ttk::radiobutton .ed.monof.r1 -text "1 (Courier)"   -value 1 \
        -variable ::ed::tmpSecMono
    pack .ed.monof.l .ed.monof.r0 .ed.monof.r1 -side left -padx 4
    pack .ed.monof -fill x -padx 4 -pady 2

    # Treeview
    frame .ed.tvf
    ttk::treeview .ed.tv -columns {label value mono} -show headings \
        -height 12 -selectmode browse
    .ed.tv heading label -text Label    -anchor w
    .ed.tv heading value -text Value    -anchor w
    .ed.tv heading mono  -text M        -anchor center
    .ed.tv column  label -width 130 -stretch 0
    .ed.tv column  value -width 340 -stretch 1
    .ed.tv column  mono  -width 30  -stretch 0
    scrollbar .ed.tvf.sb -orient vertical -command {.ed.tv yview}
    .ed.tv configure -yscrollcommand {.ed.tvf.sb set}
    pack .ed.tv .ed.tvf.sb -in .ed.tvf -side left -fill y
    pack .ed.tvf -fill both -expand 1 -padx 4

    # Load rows
    foreach row [dict get $sec content] {
        .ed.tv insert {} end -values [list [lindex $row 0] [lindex $row 1] [lindex $row 2]]
    }

    # Row edit area
    frame .ed.rowf -relief groove -borderwidth 1
    label .ed.rowf.ll -text "Label:" -width 7 -anchor w
    entry .ed.rowf.le -width 18
    label .ed.rowf.vl -text "Value:" -anchor w
    entry .ed.rowf.ve -width 40
    ttk::checkbutton .ed.rowf.mc -text "mono" -variable ::ed::tmpRowMono
    pack .ed.rowf.ll .ed.rowf.le .ed.rowf.vl .ed.rowf.ve .ed.rowf.mc \
        -side left -padx 2 -pady 3
    pack .ed.rowf -fill x -padx 4 -pady 2

    # Buttons
    frame .ed.btnf
    ttk::button .ed.btnf.add  -text "+ Zeile"   -command ::ed::tvAddRow
    ttk::button .ed.btnf.upd  -text "Uebern."    -command ::ed::tvUpdateRow
    ttk::button .ed.btnf.del  -text "- Loeschen" -command ::ed::tvDelRow
    ttk::button .ed.btnf.up   -text "^"         -command [list ::ed::tvMoveRow -1]
    ttk::button .ed.btnf.down -text "v"         -command [list ::ed::tvMoveRow  1]
    pack .ed.btnf.add .ed.btnf.upd .ed.btnf.del \
         .ed.btnf.up  .ed.btnf.down \
         -side left -padx 2 -pady 2
    pack .ed.btnf -fill x -padx 4

    # Selection sync
    bind .ed.tv <<TreeviewSelect>> ::ed::tvOnSelect
}

proc ::ed::tvOnSelect {} {
    set sel [.ed.tv selection]
    if {$sel eq ""} return
    set vals [.ed.tv item $sel -values]
    .ed.rowf.le delete 0 end; .ed.rowf.le insert 0 [lindex $vals 0]
    .ed.rowf.ve delete 0 end; .ed.rowf.ve insert 0 [lindex $vals 1]
    set ::ed::tmpRowMono [lindex $vals 2]
}

proc ::ed::tvAddRow {} {
    set l [.ed.rowf.le get]
    set v [.ed.rowf.ve get]
    set m $::ed::tmpRowMono
    .ed.tv insert {} end -values [list $l $v $m]
    set ::ed::dirty 1
}

proc ::ed::tvUpdateRow {} {
    set sel [.ed.tv selection]
    if {$sel eq ""} return
    set l [.ed.rowf.le get]
    set v [.ed.rowf.ve get]
    set m $::ed::tmpRowMono
    .ed.tv item $sel -values [list $l $v $m]
    set ::ed::dirty 1
}

proc ::ed::tvDelRow {} {
    set sel [.ed.tv selection]
    if {$sel eq ""} return
    .ed.tv delete $sel
    set ::ed::dirty 1
}

proc ::ed::tvMoveRow {dir} {
    set sel [.ed.tv selection]
    if {$sel eq ""} return
    set all [.ed.tv children {}]
    set idx [lsearch $all $sel]
    set new [expr {$idx + $dir}]
    if {$new < 0 || $new >= [llength $all]} return
    set vals [.ed.tv item $sel -values]
    .ed.tv delete $sel
    set id [.ed.tv insert {} $new -values $vals]
    .ed.tv selection set $id
    .ed.tv see $id
    set ::ed::dirty 1
}

# ----- Text editor (code / hint / list) -----

proc ::ed::uiBuildTextEditor {sec label} {
    label .ed.lbl -text $label -anchor w -foreground #555
    pack  .ed.lbl -fill x -padx 4 -pady 2
    text  .ed.txt -height 16 -width 72 -wrap none \
        -font {Courier 10} -undo 1
    scrollbar .ed.sb -orient vertical -command {.ed.txt yview}
    .ed.txt configure -yscrollcommand {.ed.sb set}
    frame .ed.txf
    pack .ed.txt .ed.sb -in .ed.txf -side left -fill y
    pack .ed.txf -fill both -expand 1 -padx 4
    .ed.txt insert 1.0 [join [dict get $sec content] "\n"]
}

# ============================================================
# Section list actions
# ============================================================

proc ::ed::addSection {} {
    variable doc
    variable secIdx
    variable dirty
    syncFromEditors
    set sec [dict create title "Neue Section" type table \
        content {} mono 0]
    dict lappend doc sections $sec
    set secIdx [expr {[llength [dict get $doc sections]] - 1}]
    set dirty 1
    uiRefreshAll
    focus .ed.title
    .ed.title selection range 0 end
}

proc ::ed::delSection {} {
    variable doc
    variable secIdx
    variable dirty
    if {$secIdx < 0} return
    set secs [dict get $doc sections]
    if {![confirmDiscard]} return
    set secs [lreplace $secs $secIdx $secIdx]
    dict set doc sections $secs
    if {$secIdx >= [llength $secs]} { incr secIdx -1 }
    set dirty 1
    uiRefreshAll
}

proc ::ed::moveSection {dir} {
    variable doc
    variable secIdx
    variable dirty
    syncFromEditors
    set secs [dict get $doc sections]
    set new  [expr {$secIdx + $dir}]
    if {$new < 0 || $new >= [llength $secs]} return
    set tmp [lindex $secs $secIdx]
    lset secs $secIdx [lindex $secs $new]
    lset secs $new    $tmp
    dict set doc sections $secs
    set secIdx $new
    set dirty  1
    uiRefreshAll
}

proc ::ed::onSelectSection {} {
    variable secIdx
    set sel [.sec.lb curselection]
    if {$sel eq ""} return
    syncFromEditors
    set secIdx [lindex $sel 0]
    uiShowSectionEditor
}

# ============================================================
# Build GUI
# ============================================================

wm title . "CSD Editor"
wm minsize . 820 600
option add *Font {Helvetica 10}
catch {tk scaling 1.0}

# Menu
menu .m
.m add cascade -label Datei -menu .m.file
menu .m.file -tearoff 0
.m.file add command -label Neu          -accel Ctrl+N \
    -command ::ed::newDoc
.m.file add command -label "Oeffnen..." -accel Ctrl+O \
    -command {
        if {![::ed::confirmDiscard]} return
        ::ed::syncFromEditors
        set idir [expr {[file isdirectory $::ed::csdDir] ? $::ed::csdDir : [pwd]}]
        set p [tk_getOpenFile -initialdir $idir \
            -filetypes {{{CSD} {.csd}} {{Alle} *}}]
        if {$p ne ""} { ::ed::loadFile $p }
    }
.m.file add command -label Speichern   -accel Ctrl+S \
    -command ::ed::saveFile
.m.file add command -label "Speichern unter..." \
    -command { ::ed::saveFile "" }
.m.file add separator
.m.file add command -label "HTML erzeugen & oeffnen" \
    -command ::ed::buildHtml
.m.file add command -label "PDF erzeugen & oeffnen" \
    -command ::ed::buildPdf
.m.file add separator
.m.file add command -label Beenden -command {
    if {$::ed::dirty} {
        if {[::ed::confirmDiscard]} exit
    } else { exit }
}
. configure -menu .m

bind . <Control-n> ::ed::newDoc
bind . <Control-o> {
    if {![::ed::confirmDiscard]} return
    ::ed::syncFromEditors
    set idir [expr {[file isdirectory $::ed::csdDir] ? $::ed::csdDir : [pwd]}]
    set p [tk_getOpenFile -initialdir $idir \
        -filetypes {{{CSD} {.csd}} {{Alle} *}}]
    if {$p ne ""} { ::ed::loadFile $p }
}
bind . <Control-s> ::ed::saveFile

# Header: title + subtitle
frame .meta -padx 6 -pady 4
label .meta.lt -text "Titel:"      -width 10 -anchor w
entry .meta.title -width 60
label .meta.ls -text "Untertitel:" -width 10 -anchor w
entry .meta.sub   -width 60
grid .meta.lt .meta.title -sticky ew -pady 1
grid .meta.ls .meta.sub   -sticky ew -pady 1
grid columnconfigure .meta 1 -weight 1
pack .meta -fill x

ttk::separator .hsep -orient horizontal
pack .hsep -fill x

# Main pane
ttk::panedwindow .pw -orient horizontal
pack .pw -fill both -expand 1

# Left: section list
frame .sec -width 200
label .sec.lbl -text "Sections:" -anchor w -foreground #555

frame .sec.bt
ttk::button .sec.bt.add  -text "+ Section" -command ::ed::addSection  -width 9
ttk::button .sec.bt.del  -text "- Loeschen" -command ::ed::delSection  -width 9
ttk::button .sec.bt.up   -text "^"         -command {::ed::moveSection -1} -width 3
ttk::button .sec.bt.down -text "v"         -command {::ed::moveSection  1} -width 3
pack .sec.bt.add .sec.bt.del .sec.bt.up .sec.bt.down \
    -side left -padx 1 -pady 3

listbox .sec.lb -width 26 -height 20 -exportselection 0 \
    -selectmode single -activestyle none
scrollbar .sec.sb -orient vertical -command {.sec.lb yview}
.sec.lb configure -yscrollcommand {.sec.sb set}
bind .sec.lb <<ListboxSelect>> ::ed::onSelectSection

pack .sec.lbl  -fill x    -padx 4 -pady 2
pack .sec.bt   -fill x    -padx 2
pack .sec.sb   -side right -fill y
pack .sec.lb   -fill both -expand 1 -padx 2

.pw add .sec -weight 0

# Right: section editor
frame .ed -padx 2
.pw add .ed -weight 1

# Status bar
label .status -text "Bereit" -anchor w -relief sunken \
    -foreground #555 -padx 4
pack .status -fill x -side bottom

bind .meta.title <KeyRelease> { set ::ed::dirty 1 }
bind .meta.sub   <KeyRelease> { set ::ed::dirty 1 }

# ============================================================
# Startup
# ============================================================
variable ::ed::tmpRowMono 0

if {$argc >= 1} {
    set p [lindex $argv 0]
    if {[file exists $p]} {
        ::ed::loadFile $p
    } else {
        ::ed::newDoc
        tk_messageBox -icon warning -message "Datei nicht gefunden: $p"
    }
} else {
    ::ed::newDoc
}