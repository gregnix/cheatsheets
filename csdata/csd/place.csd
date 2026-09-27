title    "Tk place -- Cheat Sheet"
subtitle "absolut, relativ, Anker, Groesse"
sections {
    {title "Grundbefehl" type table mono 1 content {
        {{place}             {place $w ?-option value ...?}}
        {{forget}            {place forget $w}}
        {{info}              {place info $w}}
        {{slaves}            {place slaves $parent  -- Synonym von place content}}
        {{content}           {place content $parent  -- Synonym von place slaves}}
    }}
    {title "Position" type table mono 1 content {
        {{-x -y}             {Pixel vom Parent-Ursprung (oben links)}}
        {{-relx -rely}       {0.0-1.0 relativ zur Parent-Groesse}}
        {{-anchor}           {n s e w center ne nw se sw}}
        {{-in}               {place $w -in $other  ;# anderer Parent}}
    }}
    {title "Groesse" type table mono 1 content {
        {{-width -height}    {feste Pixelgroesse}}
        {{-relwidth -relheight} {Anteil der Parent-Groesse 0.0-1.0}}
    }}
    {title "Kombination" type table mono 0 content {
        {{rel + abs}         {relx/rely mit x/y kombinierbar (Offsets)}}
        {{zentriert}         {place $w -relx 0.5 -rely 0.5 -anchor center}  1}
        {{resize}            {rel* passt sich an; feste x/y bleiben in Pixel}}
    }}
    {title "place vs pack/grid" type table mono 0 content {
        {{pack vs grid}      {NICHT mischbar im gleichen Parent -- Cavity-Mechanik kollidiert}}
        {{place + pack}      {OK -- place operiert unabhaengig von der Cavity-Mechanik}}
        {{place + grid}      {OK -- gleiche Begruendung}}
        {{Standard-Idiom}    {Hauptlayout mit pack ODER grid, Overlays mit place}}
    }}
    {title "Mischbarkeit -- der Punkt" type list content {
        {pack und grid sind inkompatibel weil beide den Parent in "Cavities" aufteilen.}
        {place setzt Widgets absolut/relativ und greift NICHT in diese Cavity-Mechanik ein.}
        {Daher: place laesst sich mit pack ODER grid im selben Parent kombinieren.}
        {Genau deshalb funktioniert place als Overlay-/Tooltip-/Dialog-Mechanismus.}
    }}
    {title "Mini-Beispiel: place ueber grid" type code content {
        {ttk::frame .c -width 400 -height 300}
        {pack .c -fill both -expand 1}
        {# Hauptlayout in .c mit grid}
        {ttk::label .c.title -text "Titel"}
        {ttk::label .c.body  -text "Inhalt"}
        {grid .c.title -row 0 -column 0 -sticky we}
        {grid .c.body  -row 1 -column 0 -sticky nsew}
        {grid columnconfigure .c 0 -weight 1}
        {grid rowconfigure .c 1 -weight 1}
        {# Overlay mit place -- funktioniert problemlos}
        {ttk::label .c.badge -text "NEU" -background yellow}
        {place .c.badge -relx 1.0 -rely 0.0 -anchor ne -x -10 -y 10}
    }}
    {title "Typische Fehler" type hint content {
        {pack und grid im gleichen Parent: nicht mischen -- der zweite Manager wirft einen Fehler.}
        {place mit pack/grid mischen: GEHT -- gerade das ist der typische Overlay-Anwendungsfall.}
        {relwidth ohne genug Platz im Parent: 0-Breite oder Clipping -- Parent-Groesse pruefen.}
    }}
    {title "Hinweise" type list content {
        {place kann mit pack ODER grid im selben Parent kombiniert werden -- nur pack+grid sind inkompatibel.}
        {Bei Resize: relx/rely/relwidth/relheight skalieren mit; feste x/y bleiben in Pixel.}
        {Dialoge/Overlays/Tooltips/Badges: place ist das Standard-Werkzeug.}
        {place info $w liefert die aktuelle Konfiguration -- zum Debuggen und Kopieren.}
    }}
}
