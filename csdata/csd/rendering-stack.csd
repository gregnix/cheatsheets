title    "Tcl/Tk Rendering Stack -- Cheat Sheet"
subtitle "Tk Canvas, tkmcairo, pdf4tcl + pdf4tcllib, tkpath -- Wann was?"
sections {
    {title "Vier Wege zur Grafik" type table mono 0 content {
        {{Tk Canvas}         {Standard-2D, Tk eingebaut, 8.0+}}
        {{tkmcairo}          {Cairo-Binding, headless oder mit Tk, neu 2026}}
        {{pdf4tcl}           {PDF erzeugen, pure Tcl, plattformunabhaengig}}
        {{tkpath / tko::path} {Canvas-Erweiterungen mit Cairo bzw. eigenem Backend}}
    }}
    {title "Tk Canvas (built-in)" type table mono 1 content {
        {{Erstellen}         {canvas .c -width 400 -height 300}}
        {{Linie}             {.c create line 0 0 100 100 -fill blue -width 2}}
        {{Rect}              {.c create rectangle 50 50 150 150 -fill yellow}}
        {{Text}              {.c create text 100 200 -text "Hi" -font {H 12}}}
        {{PostScript}        {.c postscript -file out.ps}}
        {{PDF (via pdf4tcl)} {$pdf canvas .c -x 50 -y 50 -width 400 -height 300}}
        {{Quelle}             {tkCanvas.c + tkCanv*.c}}
    }}
    {title "tkmcairo (Cairo)" type table mono 1 content {
        {{Setup}             {package require tclmcairo}}
        {{Raster}            {tclmcairo::new w h ?-format argb32?}}
        {{Vector PDF}        {tclmcairo::new w h -mode pdf -file out.pdf}}
        {{Vector SVG}        {tclmcairo::new w h -mode svg -file out.svg}}
        {{Multi-page}        {$ctx newpage}}
        {{Save}              {$ctx save out.png  ;# .png .pdf .svg .ps .eps}}
        {{Repo}              {github.com/gregnix/tclmcairo}}
    }}
    {title "pdf4tcl (PDF erzeugen)" type table mono 1 content {
        {{Setup}             {package require pdf4tcl 0.9.4-}}
        {{Erstellen}         {set pdf [pdf4tcl::new %AUTO% -paper a4 -orient true]}}
        {{Seite}             {$pdf startPage; ...; $pdf endPage}}
        {{Text}              {$pdf text "Hi" -x 50 -y 700}}
        {{Linie/Rect}        {$pdf line; $pdf rectangle; $pdf circle}}
        {{Bild}              {$pdf putImage $imgId 100 200  ;# ID via 'set imgId [$pdf addImage file.png]'}}
        {{Speichern}         {$pdf write -file out.pdf; $pdf destroy}}
    }}
    {title "pdf4tcllib (Helper-Layer)" type table mono 1 content {
        {{Setup}             {package require pdf4tcllib 0.6}}
        {{Fonts (DejaVu)}    {pdf4tcllib::fonts::init}}
        {{Unicode-sicherer Text} {pdf4tcllib::unicode::safeText $pdf "..." -x .. -y ..}}
        {{Textbreite}        {pdf4tcllib::text::width $s $size $font}}
        {{Roundedrect}       {pdf4tcllib::drawing::roundedRect $pdf x y w h r}}
        {{Layer/OCG}         {$pdf addLayer "name"; $pdf beginLayer; ...; $pdf endLayer}}
        {{Module}             {cheatsheet, pdf4tcltable, pdf4tcltext}}
    }}
    {title "Wahl-Hilfe" type table mono 0 content {
        {{Interaktive UI}     {Tk Canvas (Items mit Tags, Bindings, Drag&Drop)}}
        {{Headless Grafik}    {tkmcairo (kein Tk, kein Display noetig)}}
        {{Hochwertiges PDF}   {pdf4tcl + pdf4tcllib}}
        {{Beides + Print}     {Canvas zu pdf4tcl-canvas, dann tk print oder printlib}}
        {{Komplexe Vektoren} {tkmcairo (PDF/SVG-Mode) oder tkpath/tko::path}}
        {{Cross-Platform Print} {pdf4tcl + printlib (PDF-Pipeline)}}
    }}
    {title "Koordinatensysteme" type table mono 0 content {
        {{Tk Canvas}         {Y-down (oben links = 0,0)}}
        {{pdf4tcl Default}   {Y-down (-orient true, oben links = 0,0) -- Tk-konform}}
        {{pdf4tcl -orient 0} {Y-up (PDF-nativ, unten links = 0,0)}}
        {{Cairo}             {Y-down (oben links = 0,0)}}
        {{tk print canvas}   {Y-down direkt vom Canvas}}
    }}
    {title "Beispiel: Canvas zu PDF" type code content {
        {package require pdf4tcl 0.9.4-}
        {# .c ist ein vorhandenes Canvas-Widget mit Items}
        {update idletasks}
        {set pdf [pdf4tcl::new %AUTO% -paper a4 -orient true]}
        {$pdf startPage}
        {$pdf canvas .c -x 50 -y 50 -width 400}
        {$pdf endPage; $pdf write -file out.pdf; $pdf destroy}
    }}
    {title "Stolperfallen" type hint content {
        {pdf4tcl baseline-Bug: $pdf text -y ist Baseline, NICHT Oberkante. Erste Zeile in Box: y = boxY + fontSize.}
        {Tk Canvas vor pdf4tcl::canvas: update idletasks zwingend, sonst leerer Export.}
        {Unicode > U+00FF in pdf4tcl direkt = Crash. Immer pdf4tcllib::unicode::safeText oder CID-Fonts.}
        {tkmcairo headless: tclmcairo::new w h -mode pdf -file out.pdf  ;# kein Tk noetig.}
    }}
}
