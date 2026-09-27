title    "tko::path -- Cheat Sheet"
subtitle "Pfad-Canvas, flache Matrix, pdf4tcl cls=3"
sections {
    {title "Überblick" type table mono 0 content {
        {{Klasse}            {winfo class = TkoPath; Kommando tko::path}}
        {{pdf4tcl}           {CanvasDoTkoPathItem}}
        {{Prefix}            {kein p- wie bei tkpath — Namen teils wie klassisch}}
    }}
    {title "Item-Typen (Auswahl)" type table mono 0 content {
        {{rect}              {Rechteck}}
        {{circle}            {Kreis}}
        {{ellipse}           {Ellipse}}
        {{line}              {Linie}}
        {{polyline}          {Polylinie}}
        {{polygon}           {Polygon}}
        {{path}              {Pfad}}
        {{text}              {Text — Font-Optionen ähnlich tkpath}}
        {{image}             {Bild}}
        {{window}            {eingebettetes Widget — Export oft eingeschränkt}}
    }}
    {title "Matrix -matrix" type table mono 0 content {
        {{Form}              {flach: {a b c d tx ty} — sechs Zahlen}  1}
        {{Unterschied}       {tkpath: verschachtelt — nicht mischen}}
        {{pdf4tcl}           {Export erwartet flache Form für tko}}
    }}
    {title "Stroke (kritisch)" type table mono 0 content {
        {{-stroke}           {Default oft black; leer allein ok -- Risiko mit -fillopacity}}
        {{Vergleich}         {tkpath: leerer Stroke oft ok}}
        {{-fill}             {Füllung optional je nach Item}}
    }}
    {title "Export & Fenster" type table mono 0 content {
        {{-bbox}             {wie tkpath: immer sinnvoll angeben}}
        {{window}            {kann übersprungen sein — Changelog/pdf4tcl prüfen}}
        {{update}            {vor bbox wie üblich}}
    }}
    {title "Hinweise" type list content {
        {Nie Matrix-Form von tkpath auf tko übernehmen — falsches Layout oder Fehler.}
        {Projekt-spezifische Bugs (z. B. window-Items): pdf4tcl-Version und Release-Notes lesen.}
        {Klassisches Tk-Canvas: canvas-tk; tkpath-Details: canvas-tkpath.}
    }}
}
