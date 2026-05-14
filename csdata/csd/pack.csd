title    "Tk pack -- Cheat Sheet"
subtitle "Seiten, Füllung, expand, Reihenfolge, Abstand"
sections {
    {title "Grundbefehl" type table mono 1 content {
        {{pack}              {pack $w ?-option value …?}}
        {{forget}            {pack forget $w  ;# aus Layout entfernen}}
        {{propagate}         {pack propagate $parent 0|1}}
        {{info}              {pack info $w}}
        {{content (neu)}     {pack content $parent  -- ab Tk 8.6.10; slaves ist deprecated aber funktioniert noch}}
    }}
    {title "Position & Ausrichtung" type table mono 0 content {
        {{-side}             {top | bottom | left | right}}
        {{-anchor}           {n s e w ne nw se sw center}}
        {{-fill}             {none | x | y | both}}
        {{-expand}           {0 | 1  ;# extra Platz in Pack-Richtung}}
    }}
    {title "Abstand" type table mono 0 content {
        {{-padx}             {4 oder zwei Werte links/rechts}  1}
        {{-pady}             {4 oder zwei Werte oben/unten}  1}
        {{-ipadx}            {innerer horizontaler Rand des Widgets}}
        {{-ipady}            {innerer vertikaler Rand des Widgets}}
    }}
    {title "Reihenfolge" type table mono 1 content {
        {{-after}            {pack $w -after $other}}
        {{-before}           {pack $w -before $other}}
        {{-in}               {pack $w -in $frame  ;# Parent explizit}}
    }}
    {title "pack vs grid" type table mono 0 content {
        {{pack}              {eindimensional stapeln — schnell für Toolbars, Spalten}}
        {{grid}              {Tabellen — gleiche Spalten, komplexe Layouts}}
        {{nicht mischen}     {gleicher Parent: nur pack oder nur grid}}
    }}
    {title "Mini-Beispiel" type code content {
        {ttk::frame .f}
        {pack .f -fill both -expand 1}
        {ttk::label .f.l -text "Hallo"}
        {ttk::button .f.b -text "OK"}
        {pack .f.l -side top -fill x -padx 4 -pady 4}
        {pack .f.b -side bottom -pady 8}
        {pack [ttk::separator .f.s] -fill x -pady 4}
    }}
    {title "Typische Stolpersteine" type hint content {
        {pack und grid im selben Master: Tk meldet Fehler oder Layout wirkt zufällig — ein Geometrie-Manager pro Parent.}
        {-expand 1 ohne -fill: Widget wächst nicht sichtbar — oft -fill both oder x/y ergänzen.}
    }}
    {title "Hinweise" type list content {
        {Reihenfolge der pack-Aufrufe bestimmt die Platzvergabe (first wins bei Konflikten).}
        {-expand wirkt in Richtung der Pack-Geometrie (bei -side left/right: horizontal).}
        {pack propagate 0: Parent behält Größe; Kinder können abgeschnitten werden — Scroll-Frame beachten.}
        {pack info $w zeigt die aktuelle Konfiguration — nützlich zum Debuggen.}
    }}
}
