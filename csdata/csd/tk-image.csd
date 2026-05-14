title    "Tk image -- Cheat Sheet"
subtitle "image create photo/bitmap, copy/blank, SVG (Tk 9), Optionen"
sections {
    {title "Image-Typen" type table mono 0 content {
        {{photo}             {Foto-Image -- PPM/PNG/GIF nativ (JPEG/TIFF/BMP nur via Img-Erw.)}}
        {{bitmap}            {1-bit-Bitmap -- XBM, eingebaute Symbole (info, warning, ...)}}
        {{Tk 8.6 nativ}      {GIF + PNG + PPM/PGM (PNG ab Tk 8.6)}}
        {{Tk 9 nativ}        {alles aus 8.6 + SVG (tkImgSVGnano) -- KEIN nativer JPEG!}}
        {{Img-Erweiterung}   {JPEG, TIFF, BMP, ICO, ICNS, JPEG2000, ... (Tk 8.6 UND Tk 9)}}
    }}
    {title "Erstellen" type code content {
        {# Aus Datei}
        {set img [image create photo -file foto.png]}
        {# Leeres Image, dann fuellen}
        {set img [image create photo -width 200 -height 100]}
        {# Aus base64-Daten}
        {set img [image create photo -data $b64string -format png]}
        {# SVG (Tk 9)}
        {set img [image create photo -file logo.svg -format svg]}
        {# Bitmap}
        {set b [image create bitmap -file mark.xbm -foreground red]}
    }}
    {title "Eingebaute Bitmaps" type table mono 1 content {
        {{info}              {i im Kreis}}
        {{warning}           {! im Dreieck}}
        {{error}             {X im Kreis}}
        {{question / questhead} {?}}
        {{hourglass}         {Sanduhr}}
        {{gray12 .. gray75}  {Schraffur-Pattern (Stipple)}}
        {{Aufruf}            {-bitmap warning  -- ohne image create}}
    }}
    {title "Image-Befehle" type table mono 1 content {
        {{names}             {image names  -- Liste aller Images}}
        {{type}              {image type $img  ;# photo|bitmap}}
        {{width / height}    {image width $img;  image height $img}}
        {{delete}            {image delete $img}}
        {{inuse}             {image inuse $img  -- in einem Widget benutzt?}}
    }}
    {title "photo Subbefehle" type table mono 1 content {
        {{configure}         {$img configure -file new.png}}
        {{cget}              {$img cget -file}}
        {{copy}              {$img copy SRC ?-from x1 y1 x2 y2? ?-to x y? ?-zoom Z?}}
        {{blank}             {$img blank  -- alles transparent setzen}}
        {{put}               {$img put COLOR -to x y  -- Pixel setzen}}
        {{get}               {$img get x y  -- {r g b} (8.6) bzw. mit alpha (Tk 9)}}
        {{write}             {$img write FILE ?-format png?}}
        {{data}              {$img data ?-format png?  -- base64-String}}
    }}
    {title "Skalieren / Croppen" type code content {
        {set src [image create photo -file foto.png]}
        {# 50% verkleinern (Subsample)}
        {set scaled [image create photo]}
        {$scaled copy $src -subsample 2 2}
        {# 200% vergroessern (Zoom)}
        {set big [image create photo]}
        {$big copy $src -zoom 2 2}
        {# Ausschnitt}
        {set crop [image create photo]}
        {$crop copy $src -from 100 100 300 300}
    }}
    {title "Lifecycle" type table mono 0 content {
        {{Lifetime} {Image bleibt bis explizites image delete -- KEIN automatisches GC! Image-Vars die aus dem Scope fallen loeschen das Bild NICHT}}
        {{Falle}              {.c create image -image [image create ...]  -- VAR halten!}}
        {{Refs}               {set img [...]  -- damit Bild im Tcl-Var-Scope ueberlebt}}
        {{Loeschen}           {image delete $img -- entfernt selbst wenn referenziert}}
    }}
    {title "Beispiel: Photo in Canvas" type code content {
        {package require Tk}
        {set img [image create photo -file foto.png]}
        {canvas .c -width 400 -height 300 -bg white}
        {.c create image 50 50 -image $img -anchor nw}
        {# WICHTIG: $img muss im Scope leben}
        {pack .c}
    }}
    {title "Beispiel: SVG mit Skalierung (Tk 9)" type code content {
        {# Tk 9 nano-SVG: skaliert auf -width / -height der photo}
        {set svg [image create photo -file logo.svg -format svg]}
        {# Bei sehr grosser SVG: pre-skaliert laden (Option direkt mit -file)}
        {set svg [image create photo -file logo.svg -format {svg -scale 0.5}]}
    }}
    {title "Stolperfallen" type hint content {
        {Inline-Image ohne Var: Name geht verloren -- man kann das Bild nicht mehr ansprechen. KEIN GC! Image existiert weiter, "image names" zeigt es. Trotzdem: IMMER set img [...] verwenden, sonst kein Zugriff.}
        {photo + JPEG: in Tk 8.6 UND Tk 9 Img-Erweiterung noetig (package require Img). Tk 9 brachte nur SVG als neues natives Format -- KEIN JPEG.}
        {get gibt {r g b} (Tk 8.6) bzw. {r g b a} (Tk 9 mit Alpha) -- Anzahl pruefen!}
        {SVG-Format-Optionen werden als Liste an -format uebergeben: -format {svg -scale 2.0}.}
        {image inuse zeigt nur Tk-Widgets -- pdf4tcl-Verwendungen werden NICHT erkannt.}
    }}
}
