title    "Canvas → PDF (pdf4tcl) -- Cheat Sheet"
subtitle "canvas-Widget in eine PDF-Seite zeichnen"
sections {
    {title "Grundaufruf" type code content {
        {update idletasks  ;# Canvas muss gerendert sein}
        {set bb [$c bbox all]}
        {$pdf canvas $c -bbox $bb -x 50 -y 50 -width 400 -height 300}
    }}
    {title "Optionen $pdf canvas" type table mono 1 content {
        {{-bbox}             {Quellbereich im Canvas — bei tkpath/tko Pflicht}}
        {{-x / -y}           {Position der Zeichenfläche auf der PDF-Seite}}
        {{-width/-height}    {Größe der Zeichenfläche auf der Seite}}
        {{-sticky}           {nw (Default), ns, ew, nsew — Einpassen}}
        {{-bg}               {Hintergrund mitzeichnen (0/1)}}
        {{-fontmap}          {Tk-Fontname → PDF-Font (Mapping)}}
        {{Rückgabe}          {Bounding-Box in PDF-Koordinaten}  0}
    }}
    {title "Backends" type table mono 0 content {
        {{tk::canvas}        {klassisches Canvas — pdf4tcl: CanvasDoItem}}
        {{tkpath}            {PathCanvas — Matrix verschachtelt; siehe canvas-tkpath}}
        {{tko::path}         {flache Matrix; siehe canvas-tko}}
    }}
    {title "Pflicht vor Export" type table mono 0 content {
        {{update}            {update oder update idletasks — Layout/Items fertig}}
        {{-bbox}             {bei tkpath/tko: immer -bbox [$w bbox all]}}
        {{-orient}           {pdf4tcl -orient true; zu page::context passend}}
        {{Text -y}           {Baseline, nicht Oberkante}}
    }}
    {title "Typisches Pattern" type code content {
        {wm withdraw .}
        {canvas .c -width 400 -height 300}
        {pack .c}
        {update idletasks}
        {set pdf [pdf4tcl::new %AUTO% -paper a4 -orient true]}
        {$pdf startPage}
        {$pdf canvas .c -bbox [.c bbox all] -x 50 -y 50}
        {$pdf endPage}
        {$pdf write -file out.pdf}
        {$pdf destroy}
    }}
    {title "Bild + Canvas-Image" type table mono 0 content {
        {{addImage}          {$pdf addImage … — Photo zuerst in PDF registrieren}  1}
        {{create image}      {.c create image x y -image $photo}  1}
        {{tkpath}            {pimage — siehe canvas-tkpath}}
        {{Tipp}              {update vor bbox — sonst falsche Maße}}
    }}
    {title "Hinweise" type list content {
        {Spline/Bezier: pdf4tcl zeichnet Kurven — splinesteps i. d. R. nicht wie am Bildschirm nötig.}
        {Unterschiedliche Canvas-Klassen (tk::canvas vs PathCanvas vs tko): eigene Cheat-Sheets canvas-tk, canvas-tkpath, canvas-tko.}
        {pdf4tcl-Version und Changelog zu Canvas-Export in der Projekt-Doku prüfen.}
    }}
}
