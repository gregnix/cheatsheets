# csdload.tcl -- Robustes Laden von .csd Dateien
#
# .csd Files sind syntaktisch eine Folge von Tcl-Befehlen:
#   title    "..."
#   subtitle "..."
#   sections { ... }
#
# Dieses Format erlaubt Kommentare (#), `set`-Statements, oder beliebige
# andere Tcl-Konstrukte am Top-Level. Wir lesen sie in einem isolierten
# safe-Interp, in dem nur `title`, `subtitle`, `sections` definiert sind,
# und sammeln deren Argumente in einem Dict ein.
#
# Vorteil gegenueber `string trim` + `dict get`:
#  - Kommentare am Dateianfang werden ignoriert (z.B. von Auto-Sync-Tools).
#  - `set`-Helper im Dateikopf werden korrekt evaluiert.
#  - Reine "Tcl-Daten"-Files funktionieren weiterhin (es ist eine Untermenge).
#
# Benutzung:
#   source /path/to/lib/csdload.tcl
#   set data [csdload::load /path/to/foo.csd]
#   dict get $data title
#   dict get $data sections

package provide csdload 1.0

namespace eval ::csdload {
    variable acc
}

# Internal: collector procs run inside the safe interp via aliases.
proc ::csdload::_setTitle    {{value ""}} {variable acc; dict set acc title    $value}
proc ::csdload::_setSubtitle {{value ""}} {variable acc; dict set acc subtitle $value}
proc ::csdload::_setSections {{value {}}} {variable acc; dict set acc sections $value}

# Public: read a .csd file and return its content as a dict.
# Always returns a dict with keys: title, subtitle, sections
# (title/subtitle may be empty strings, sections may be an empty list).
proc ::csdload::load {path} {
    variable acc
    set acc [dict create title "" subtitle "" sections [list]]

    set f [open $path r]
    fconfigure $f -encoding utf-8
    set src [read $f]
    close $f

    set ip [interp create -safe]
    $ip alias title    ::csdload::_setTitle
    $ip alias subtitle ::csdload::_setSubtitle
    $ip alias sections ::csdload::_setSections

    set rc [catch {$ip eval $src} err opts]
    interp delete $ip

    if {$rc != 0} {
        return -options $opts "Parse error in [file tail $path]: $err"
    }
    return $acc
}

# Validate that the dict has at least title and sections.
# Returns "" if OK, error message otherwise.
proc ::csdload::validate {data} {
    if {[dict get $data title] eq ""} {
        return "missing title"
    }
    if {[llength [dict get $data sections]] == 0} {
        return "no sections"
    }
    return ""
}
