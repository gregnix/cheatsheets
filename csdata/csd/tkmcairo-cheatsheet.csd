title    "tkmcairo 0.1 -- Cheat Sheet"
subtitle "Cairo-based Tk widgets -- surface, plot, viewport, svgview, pageview, scene"
sections {
    {title "Was ist tkmcairo?" type table mono 0 content {
        {{Was}               {Cairo-gerenderte Tk-Widgets ueber tclmcairo}}
        {{Wie}               {ttk::label + photo image; off-screen Cairo -> topng/toppm}}
        {{Vorteil}           {Antialiased, Vector-Export (PDF/SVG/PS), kein tkpath}}
        {{Anforderung}       {Tcl/Tk 8.6+, tclmcairo 0.3.3+ (0.3.5 fuer image_load/toppm)}}
        {{Repo}              {github.com/gregnix/tkmcairo}}
    }}
    {title "Module-Uebersicht" type table mono 0 content {
        {{surface}           {Core: Cairo-Drawing-Widget mit -drawcommand}}
        {{plot}              {Diagramm-Widget: line/area/bar/scatter/pie}}
        {{viewport}          {Scrollbar/zoombarer Wrapper um surface}}
        {{svgview}           {SVG-Viewer (lunasvg oder svg2cairo)}}
        {{pageview}          {PDF-Viewer (pdfiumtcl/poppler)}}
        {{scene}             {Retained-mode Scene-Graph mit Dirty-Tracking}}
        {{coords / axis}     {Helpers fuer Koord-Transforms + Achsen}}
    }}
    {title "Setup" type code content {
        {package require tkmcairo::surface}
        {package require tkmcairo::plot}
        {# tclmcairo muss findbar sein:}
        {set ::env(TCLMCAIRO_LIBDIR) /usr/lib/tcltk/tclmcairo0.3.5}
        {tcl::tm::path add /path/to/tkmcairo/tcl}
    }}
    {title "surface -- Quick Start" type code content {
        {package require Tk}
        {package require tkmcairo::surface}
        {tkmcairo::surface .s -width 400 -height 300 -drawcommand {myDraw $ctx $w $h}}
        {pack .s -fill both -expand 1}
        "proc myDraw {ctx w h} {"
        {    $ctx clear 1 1 1}
        {    $ctx circle [expr {$w/2.0}] [expr {$h/2.0}] 80 -fill {1 0.8 0.2}}
        {    $ctx text [expr {$w/2.0}] [expr {$h/2.0}] "tkmcairo" -anchor center}
        "}"
    }}
    {title "surface -- Optionen" type table mono 1 content {
        {{-width / -height}  {Initial-Groesse in Pixeln}}
        {{-drawcommand}      {Script: erhaelt $ctx $w $h als Args}}
        {{-background}       {{r g b} Hintergrund (default 1 1 1)}}
        {{-autoresize}       {0/1 (default 1) -- Redraw bei Resize}}
    }}
    {title "surface -- Widget-Befehle" type table mono 1 content {
        {{$w redraw}         {Force Redraw}}
        {{$w export FILE}    {.png .pdf .svg .ps .eps}}
        {{$w ctx}             {tclmcairo-Context-Objekt}}
        {{$w width / height}  {aktuelle Pixel-Groesse}}
        {{$w configure ...}   {Optionen aendern}}
    }}
    {title "plot -- API" type code content {
        {package require tkmcairo::plot}
        {tkmcairo::plot .p -width 600 -height 400 -title "Sales 2026" -padding {60 30 20 50}}
        {.p xaxis -label "Quartal" -min 1 -max 4 -ticks 4}
        {.p yaxis -label "k EUR"  -min 0 -max 100 -grid 1}
        {.p series line  q1 -data {1 30 2 55 3 70 4 90} -color {0.2 0.5 0.9}}
        {.p series scatter q1pts -data {1 30 2 55 3 70 4 90} -markersize 5}
        {.p series bar   q2 -data {Jan 30 Feb 50 Mar 80} -color {0.9 0.4 0.2}}
        {pack .p -fill both -expand 1}
    }}
    {title "plot -- Series-Typen" type table mono 1 content {
        {{line}              {-data {x y x y ...} -color -width -dash -marker}}
        {{area}              {-data {x y ...} -color -alpha -width}}
        {{scatter}           {-data {x y ...} -color -markersize}}
        {{bar}               {-data {label val ...} -color -alpha}}
        {{pie}               {seit 0.2 -- Daten als {label value ...}}}
    }}
    {title "viewport -- Zoom + Pan" type code content {
        {package require tkmcairo::viewport}
        {tkmcairo::viewport .v -worldwidth 2000 -worldheight 2000 -drawcommand worldDraw -scrollbars 1}
        {pack .v -fill both -expand 1}
        {.v zoom 1.5         ;# 1.5x reinzoomen}
        {.v zoomfit          ;# komplette Welt sichtbar}
        {.v zoom1            ;# 1:1}
        {.v pan 100 50}
        {set wxy [.v screenToWorld $px $py]}
        {set sxy [.v worldToScreen $wx $wy]}
    }}
    {title "svgview -- SVG-Viewer" type code content {
        {package require tkmcairo::svgview}
        {tkmcairo::svgview .sv -file logo.svg -renderer auto}
        {# renderer: auto | luna (lunasvg) | svg2cairo (tDOM)}
        {pack .sv -fill both -expand 1}
        {.sv load other.svg}
        {.sv zoomfit; .sv zoom 2.0}
        {lassign [.sv svgsize] w h}
    }}
    {title "pageview -- PDF-Viewer" type code content {
        {package require tkmcairo::pageview}
        {tkmcairo::pageview .pv -file doc.pdf -dpi 150}
        {# Backends: pdfium (pdfiumtcl) bevorzugt, sonst poppler (pdftoppm)}
        {pack .pv -fill both -expand 1}
        {.pv load other.pdf}
        {.pv next; .pv prev; .pv page 0; .pv last}
        {.pv zoomfit; .pv zoom 1.5}
    }}
    {title "scene -- Retained Mode" type code content {
        {package require tkmcairo::scene}
        {tkmcairo::surface .s -width 400 -height 300}
        {set scn [tkmcairo::scene new .s]}
        {set id1 [$scn add rect 10 10 100 50 -fill {0.2 0.5 0.9}]}
        {set id2 [$scn add text 60 35 60 35 -text "Hi" -anchor center]}
        {$scn update $id1 -fill {1 0.4 0.2}   ;# dirty -> redraw}
        {$scn delete $id2}
        {$scn render   ;# nur bei dirty=1}
    }}
    {title "Pan/Zoom mit tclmcairo 0.3.5 image-pool" type code content {
        {# imageviewer-Pattern: image_load + image_blit + toppm}
        "tkmcairo::surface .iv -drawcommand {drawIV $ctx $w $h}"
        {set ::imgId 0}
        "proc loadImage {ctx file} {"
        {    if {$::imgId} { $ctx image_free $::imgId }}
        {    set ::imgId [$ctx image_load $file]}
        "}"
        "proc drawIV {ctx w h} {"
        {    if {!$::imgId} return}
        {    $ctx clear 1 1 1}
        {    $ctx image_blit $::imgId $::panX $::panY -width [expr {int($::iw*$::zoom)}]}
        "}"
    }}
    {title "Architektur-Trick" type code content {
        {# Widget-Befehl via rename + interp alias:}
        {ttk::frame .s}
        {rename .s ::tkmcairo::surface::_frame__s   ;# Window ueberlebt rename}
        {interp alias {} .s {} ::tkmcairo::surface::_cmd .s}
        {# Hat zur Folge: .s redraw / .s ctx funktioniert wie ueblich}
        {# Namespace S_$widget haelt alle internen State-Variablen}
    }}
    {title "Stolperfallen" type hint content {
        {tclmcairo MUSS gefunden werden -- entweder via TCLMCAIRO_LIBDIR oder auto_path. Sonst 'package not found'.}
        {Windows: Cairo-DLLs aus MSYS2 muessen NEBEN tclmcairo liegen -- BAWT bringt sie nicht mit.}
        {plot 0.1: keine Clipping-Logik -- Datenpunkte ausserhalb plot area werden gezeichnet. Eigenes clip_rect setzen.}
        {viewport vs surface: viewport hat eigenen world-coord-Space; -drawcommand bekommt $ctx fuer den ganzen Welt-Bereich.}
        {pageview braucht pdfiumtcl ODER poppler (pdftoppm/pdfinfo) -- ohne beides: Fehler beim load.}
        {scene::render rendert nur wenn dirty=1 -- Force-Redraw via $surface redraw.}
    }}
}
