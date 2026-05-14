title    "pdf4tcl Grafik & Farben -- Cheat Sheet"
subtitle "Worked Examples: Linien, Pfade, Transformationen, Patterns"
sections {
    {title "Farb-Modell" type table mono 1 content {
        {{Bereich}           {0.0 .. 1.0 (NICHT 0..255)}}
        {{Strichfarbe}       {$pdf setStrokeColor r g b}}
        {{Fuellfarbe}        {$pdf setFillColor r g b}}
        {{Umrechnen 255}     {expr {$x / 255.0}}}
        {{Hex -> Float}      {scan #FF8000 "#%2x%2x%2x" r g b; expr {$r/255.0} -- $_ existiert NICHT in Tcl!}}
        {{Default}           {Schwarz fuer beide; Reset: setStrokeColor 0 0 0}}
    }}
    {title "Hex -> RGB-Helfer" type code content {
        "proc hex2rgb {hex} {"
        {    scan $hex "#%2x%2x%2x" r g b}
        {    list [expr {$r/255.0}] [expr {$g/255.0}] [expr {$b/255.0}]}
        "}"
        {set blau [hex2rgb #1f77b4]}
        {$pdf setFillColor {*}$blau}
    }}
    {title "Linien" type code content {
        {# Einfache Linie}
        {$pdf setStrokeColor 0 0 0}
        {$pdf line 50 700 200 700}
        {# Breite + gestrichelt}
        {$pdf setLineWidth 1.5}
        {$pdf setLineStyle 1.5 4 2     ;# width + dash-Werte als getrennte Args (args, NICHT Liste!)}
        {$pdf line 50 680 200 680}
        {# Reset auf durchgezogen}
        {$pdf setLineStyle 1.0           ;# width allein -> solid}
    }}
    {title "Rechtecke -- Stile" type code content {
        {# Nur Rahmen}
        {$pdf rectangle 50 600 100 50          ;# x y w h}
        {# Gefuellt (kein Rahmen)}
        {$pdf setFillColor 1 0.9 0.6}
        {$pdf rectangle 200 600 100 50 -filled 1 -stroke 0}
        {# Beides}
        {$pdf setFillColor 0.9 1 0.9}
        {$pdf setStrokeColor 0 0.5 0}
        {$pdf rectangle 350 600 100 50 -filled 1 -stroke 1}
    }}
    {title "Tabellenzelle (Hintergrund + Text)" type code content {
        "proc cell {pdf x y w h fill text} {"
        {    set saveFill [list]}
        {    $pdf setFillColor {*}$fill}
        {    $pdf rectangle $x $y $w $h -filled 1 -stroke 0}
        {    $pdf setFillColor 0 0 0}
        {    $pdf setFont 10 Helvetica}
        {    $pdf text $text -x [expr {$x+5}] -y [expr {$y+$h-12}]}
        "}"
        {cell $pdf 50 500 100 20 {0.95 0.95 1.0} "Header"}
    }}
    {title "Kreise & Ellipsen" type code content {
        {# Kreis}
        {$pdf circle 200 400 30                 ;# cx cy r}
        {# Gefuellt}
        {$pdf circle 280 400 30 -filled 1 -stroke 1}
        {# Ellipse: cx cy rx ry (Mittelpunkt + Radien!)}
        {$pdf oval 100 400 50 20                ;# cx=100 cy=400 rx=50 ry=20}
        {# Mit Optionen wie rectangle: -filled, -stroke}
    }}
    {title "Pfade -- Polygon + Bezier" type code content {
        {# Polygon -- als Liste von Punkten}
        {$pdf polygon 100 300 150 280 200 300 175 350 125 350 -filled 1}
        {# Bezier-Kurve gibt es als METHODE nicht in pdf4tcl -- Pfad ueber curveto in Pfad-API}
        {# Workaround: line-Segmente fuer einfache Kurven, oder canvas-tkpath fuer komplexe Pfade}
    }}
    {title "Transformationen" type table mono 1 content {
        {{gsave}             {$pdf gsave  -- Transform-Stack push}}
        {{grestore}          {$pdf grestore  -- pop, alles vorher zurueck}}
        {{translate}         {$pdf translate dx dy}}
        {{rotate}            {$pdf rotate degrees}}
        {{scale}             {$pdf scale sx sy}}
        {{transform 1 Argl}  {$pdf transform a b c d e f  -- Matrix direkt}}
    }}
    {title "Beispiel: gedrehter Text" type code content {
        {$pdf gsave}
        {$pdf translate 300 400}
        {$pdf rotate 45}
        {$pdf setFont 14 Helvetica-Bold}
        {$pdf text "schraeg" -x 0 -y 0}
        {$pdf grestore}
        {# WICHTIG: gsave/grestore IMMER paaren -- sonst leakt Transform}
    }}
    {title "Gradienten" type code content {
        {# linearGradient: x1 y1 x2 y2 color1 color2 -- nur ZWEI Farben}
        {$pdf linearGradient 50 700 350 700 {1 0 0} {0 0 1}   ;# rot -> blau}
        {# radialGradient: cx1 cy1 r1 cx2 cy2 r2 color1 color2 -- zwei Kreise + zwei Farben}
        {$pdf radialGradient 200 600 5 200 600 80 {1 1 1} {0 0 0.5}}
        {# Hinweis: kein Name, keine Stops-Liste. Pro Gradient ein direkter Aufruf.}
    }}
    {title "Patterns -- haeufige Faellen" type table mono 0 content {
        {{Tabelle}           {Header-cell + N Daten-cells; Spalten-X als Liste vorhalten}}
        {{Diagramm-Achsen}   {gsave + translate auf Origin, dann line von 0 0 zu (w,0)/(0,h)}}
        {{Footer auf jeder Seite} {nach jedem startPage einen drawFooter-Helper rufen}}
        {{Wasserzeichen}     {gsave + setFillColor 0.9 0.9 0.9 + grosser rotierter Text + grestore}}
        {{Vektor-Logo}       {Pfade in Helper-Proc; aufrufen mit translate fuer Position}}
    }}
    {title "Beispiel: einfaches Balkendiagramm" type code content {
        {set values {30 70 50 90 40}}
        {set x 50; set y 200; set bw 30; set h 100}
        "foreach v $values {"
        {    set bh [expr {$v * $h / 100.0}]}
        {    $pdf setFillColor 0.2 0.5 0.9}
        {    $pdf rectangle $x [expr {$y - $bh}] $bw $bh -filled 1 -stroke 0}
        {    $pdf setFillColor 0 0 0}
        {    $pdf text $v -x [expr {$x + 5}] -y [expr {$y + 12}]}
        {    incr x [expr {$bw + 10}]}
        "}"
    }}
    {title "Stolperfallen" type hint content {
        {gsave/grestore PAARWEISE -- Verschachteln OK, aber jedes gsave braucht ein grestore. Sonst leakt Transform auf Folgeseiten.}
        {Y-Achse: Default ist Y-up (PDF Standard). Mit -orient true wird auf Y-down gestellt -- nicht mischen.}
        {setStrokeColor / setFillColor wirken auf NACHFOLGENDE draw-Befehle -- Reset nach jedem Element fuer Klarheit.}
        {pdf4tcl Farb-Bereich ist 0.0 - 1.0 -- 255-Eingaben werden NICHT validiert, ergeben einfach kraftloses ueberhelles Ergebnis.}
        {circle/oval mit -filled 1 ohne -stroke 0: zieht zusaetzlich Rand mit aktueller Strichfarbe. Explizit -stroke setzen.}
    }}
}
