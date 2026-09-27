# cheatsheet-0.1.tm v0.1.1 -- THIN ADAPTER
# ============================================================
#
# Seit 2026-05-13 ist cheatsheet ein Adapter zu docir::tilepdf:
#
#   CSD-Dict  --docir::csd::toSheets-->  Sheets-Liste
#   Sheets    --docir::tilepdf::renderSheets-->  PDF
#
# Der gesamte Render-Algorithmus (Pagination, Spalten-Split, Unicode-
# Fonts mit fontMode strict/warn/silent, Themes, Inline-Markup) wohnt
# jetzt in docir::tilepdf-0.1.tm und ist dort gepflegt -- Bugfixes
# kommen automatisch hier an.
#
# Backward-Compatibility: Public API (fromDict, fromDicts, getStyle,
# setStyle, _sectionHeight) ist unveraendert. Aufrufer in
# app/csd_to_pdf.tcl und app/measure_csd_height.tcl brauchen nichts
# anzupassen.

package require docir
package require docir::tilepdf
package require docir::csdSource

package provide cheatsheet 0.1

namespace eval cheatsheet {
    namespace export fromDict fromDicts getStyle setStyle
}

# ---------------------------------------------------------------------------
# Public API -- High-Level CSD -> PDF
# ---------------------------------------------------------------------------

# fromDict: ein CSD-Dict -> PDF (1 Sheet)
#
#   data: dict mit Keys title, subtitle, sections
#   Jede section: dict mit title, type (table|code|hint|list), content, ?mono?
proc cheatsheet::fromDict {outfile data args} {
    set sheets [::docir::csd::toSheets $data]
    return [::docir::tilepdf::renderSheets $sheets $outfile {*}$args]
}

# fromDicts: Liste von CSD-Dicts -> Multi-Sheet-PDF
proc cheatsheet::fromDicts {outfile datalist args} {
    set sheets [::docir::csd::toSheets $datalist]
    return [::docir::tilepdf::renderSheets $sheets $outfile {*}$args]
}

# ---------------------------------------------------------------------------
# Style-Konfiguration -- Proxies zu docir::tilepdf::Style
# ---------------------------------------------------------------------------
#
# getStyle/setStyle reichen Konfigurations-Werte (aktuell nur fontMode:
# strict|warn|silent) an docir::tilepdf weiter. Die Werte werden bei
# der naechsten render-Operation wirksam.

proc cheatsheet::getStyle {} {
    return [array get ::docir::tilepdf::Style]
}

proc cheatsheet::setStyle {args} {
    foreach {k v} $args {
        switch -- $k {
            fontMode {
                set ::docir::tilepdf::Style($k) $v
            }
            default {
                return -code error "cheatsheet::setStyle: unbekannte Option '$k' (erwartet: fontMode)"
            }
        }
    }
}

# ---------------------------------------------------------------------------
# Internal API -- Backward-Compat fuer app/measure_csd_height.tcl
# ---------------------------------------------------------------------------

# _sectionHeight: schaetzt vertikale Hoehe einer CSD-Section in pt.
#
# CSD-Section-Format ist auf Sheet-Section-Ebene strukturell identisch
# (gleiche Keys title/type/content, gleiche llength-Charakteristik),
# also direktes Durchreichen an die docir-Implementierung.
proc cheatsheet::_sectionHeight {section} {
    return [::docir::tilepdf::_sectionHeight $section]
}
