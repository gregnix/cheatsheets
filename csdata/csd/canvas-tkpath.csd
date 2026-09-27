title    "tkpath / PathCanvas -- Cheat Sheet"
subtitle "Gradienten, Matrix, p*-Items (pdf4tcl cls=2)"
sections {
    {title "Überblick" type table mono 0 content {
        {{Klasse}            {PathCanvas — tkpath-Erweiterung}}
        {{Prefix}            {viele Items mit p-: prect, ptext, pline, …}}
        {{pdf4tcl}           {CanvasDoTkpathItem — Matrix verschachtelt}}
    }}
    {title "Item-Typen (Auswahl)" type table mono 0 content {
        {{prect}             {Rechteck mit optional abgerundeten Ecken}}
        {{circle}            {Kreis — oft -r Radius}}
        {{ellipse}           {Ellipse}}
        {{pline}             {Linie (zwei Punkte, Pfeile; kein Bezier)}}
        {{polyline}          {Polylinie -- separat von pline}}
        {{ppolygon}          {Polygon}}
        {{path}              {SVG-ähnlicher Pfad}}
        {{ptext}             {Text — andere Font-Optionen als tk::canvas}}
        {{pimage}            {Bild im Pfad-Kontext}}
        {{group}             {Gruppe}}
    }}
    {title "Matrix -matrix" type table mono 0 content {
        {{Form}              {verschachtelt: {{a b} {c d} {tx ty}}}  1}
        {{Bedeutung}         {affine Transformation; Reihenfolge beachten}}
        {{pdf4tcl}           {Export nutzt diese Form}}
    }}
    {title "Stroke & Fill" type table mono 0 content {
        {{-stroke}           {Farbe; leerer Stroke oft erlaubt}}
        {{-fill}             {Füllung oder Gradient-ID}}
        {{-strokewidth}      {Linienbreite}}
    }}
    {title "Gradienten" type code content {
        {set g [$w gradient create linear -stops {{0 red} {1 blue}}]}
        {$w create prect 10 10 200 100 -fill $g}
        {set r [$w gradient create radial -stops {{0 white} {1 "#0055aa"}}]}
        {$w create circle 100 100 -r 50 -fill $r}
    }}
    {title "ptext — Optionen (Auswahl)" type table mono 0 content {
        {{-text}             {Zeichenkette}}
        {{-fontfamily}       {-fontsize -fontweight -fontslant}}
        {{-textanchor}       {start | middle | end}}
        {{-fill}             {Farbe}}
    }}
    {title "Hinweise" type list content {
        {pdf4tcl: bei PathCanvas immer -bbox angeben — siehe canvas-pdf-export.}
        {tko::path unterscheidet sich (flache Matrix, Stroke-Pflicht) — eigenes Blatt canvas-tko.}
        {tkpath-Doku / Demos im tkpath-Paket für vollständige Item-Listen.}
    }}
}
