title    "Tk grid -- Cheat Sheet"
subtitle "Zeilen, Spalten, sticky, weight, rowspan"
sections {
    {title "Grundbefehl" type table mono 1 content {
        {{grid}              {grid $w -row 0 -column 1 ?-option ...?}}
        {{forget}            {grid forget $w}}
        {{remove}            {grid remove $w  ;# ausblenden, Config bleibt}}
        {{bbox}              {grid bbox $master 0 0 1 2}}
        {{location}          {grid location $master $x $y}}
        {{propagate}         {grid propagate $parent 0|1}}
        {{size}              {grid size $master}}
        {{content (neu)}     {grid content $master -row 0 -column 1  -- ab Tk 8.6.10; slaves ist deprecated}}
    }}
    {title "Zelle & Dehnung" type table mono 1 content {
        {{-row}              {Zeilenindex ab 0}  0}
        {{-column}           {Spaltenindex ab 0}  0}
        {{-rowspan}          {über mehrere Zeilen}}
        {{-columnspan}       {über mehrere Spalten}}
        {{-sticky}           {n s e w  Kombination z.B. nsew (=füllen)}}
    }}
    {title "Abstand" type table mono 0 content {
        {{-padx}             {4 oder zwei Werte links/rechts}  1}
        {{-pady}             {4 oder zwei Werte oben/unten}  1}
        {{-ipadx}            {innerer Rand des Widgets}}
        {{-ipady}            {innerer Rand des Widgets}}
    }}
    {title "rowconfigure / columnconfigure" type table mono 1 content {
        {{-weight}           {1  ;# teilt extra Platz proportional}}
        {{-minsize}          {Mindestgröße in Pixel}}
        {{-uniform}          {gleiche Größe gleicher Gruppe}}
        {{Spalte 0 weight}   {grid columnconfigure . 0 -weight 1}}
        {{Schleife}          {foreach i {0 1 2} {grid columnconfigure . $i -weight 1}}}
    }}
    {title "Mini-Beispiel" type code content {
        {ttk::frame .f}
        {grid .f -sticky nsew}
        {grid columnconfigure . 0 -weight 1}
        {grid rowconfigure . 0 -weight 1}
        {ttk::label .f.l -text "Eingabe"}
        {ttk::entry .f.e}
        {grid .f.l -row 0 -column 0 -sticky w -padx 4 -pady 4}
        {grid .f.e -row 0 -column 1 -sticky ew -pady 4}
    }}
    {title "Hinweise" type list content {
        {sticky nsew: Zelle wächst mit (Spalte/Zeile brauchen oft -weight 1).}
        {grid remove vs forget: remove behält grid-Optionen für späteres grid wieder.}
        {Ein Parent: meist entweder alles pack oder alles grid — nicht mischen.}
    }}
}
