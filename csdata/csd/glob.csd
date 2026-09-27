title    "Tcl glob -- Cheat Sheet"
subtitle "Dateipfade auflisten -- Muster wie die Shell"
sections {
    {title "Syntax" type table mono 0 content {
        {{Form}              {glob ?-option ...? pattern ?pattern ...?}  1}
        {{Mehrere Pattern}   {glob *.c *.h  -- mehrere Argumente, keine Braces drumrum}  1}
        {{Rueckgabe}         {Liste der passenden Pfadnamen; Reihenfolge nicht garantiert}}
        {{-nocomplain}       {8.6: leere Liste statt Fehler; 9.0: leeres Ergebnis ist Default, Option ohne Wirkung}}
        {{-types}            {nach Dateityp filtern -- siehe Abschnitt types}  1}
    }}
    {title "Pfad und Tiefe" type table mono 0 content {
        {{-directory}        {nur in diesem Verzeichnis suchen}  1}
        {{-join}             {Verzeichnis + Muster als ein Pfad zusammenfassen}  1}
        {{-path}             {Basis-Pfad (aeltere Tcl-Versionen / Kompatibilitaet)}}
        {{-tails}            {nur Dateinamen relativ, nicht voller Pfad}}
    }}
    {title "Muster (Glob)" type table mono 0 content {
        {{*}                 {beliebig viele Zeichen IM SEGMENT (matcht keine /)}}
        {{?}                 {genau ein Zeichen}}
        {{[abc]}             {eine der Zeichen in Klammern}}
        {{[a-z]}             {Range a-z (nur ASCII!)}}
        {{a,b,c (in Braces)} {Brace-Gruppe -- a, b oder c (Alternativen)}}
        {{Achtung ** }       {** ist KEIN rekursives Muster in Tcl -- wird wie * behandelt!}}
    }}
    {title "Keine **-Rekursion in Tcl" type hint content {
        {Tcls glob hat KEINE Rekursion durch Subdirectories.}
        {** ist KEIN Spezial-Token -- wird wie * behandelt (matcht innerhalb eines Segments).}
        {Fuer rekursive Suche: fileutil::find aus Tcllib, ODER eigene proc mit glob + Rekursion.}
        {Beispiel rekursiv: package require fileutil; fileutil::findByPattern $root *.tcl}
    }}
    {title "-types (Auswahl)" type table mono 0 content {
        {{f}                 {normale Dateien}}
        {{d}                 {Verzeichnisse}}
        {{l}                 {symbolische Links (wo verfuegbar)}}
        {{hidden}            {versteckte Dateien (Unix und Windows)}}
        {{Kombination}       {glob -types {d f} ... -- mehrere Typen moeglich}}
    }}
    {title "glob vs file" type table mono 0 content {
        {{glob}              {Muster auf viele Namen gleichzeitig}}
        {{file exists}       {ein Pfad ja/nein}}
        {{file join}         {Pfad zusammensetzen -- vor glob oft nuetzlich}}
        {{file normalize}    {glob normalisiert nicht -- bei Bedarf file normalize}}
    }}
    {title "Beispiele" type code content {
        {glob *.tcl}
        {glob *.c *.h            ;# mehrere Patterns als getrennte Argumente!}
        {glob -directory /tmp *.log}
        {glob -nocomplain -types f *.txt}
        {glob -path $dir -tails *}
        {glob -types d *}
        {# Rekursiv NUR ueber Tcllib:}
        {package require fileutil}
        {set all_tcl [fileutil::findByPattern $root *.tcl]}
    }}
    {title "Typische Stolpersteine" type hint content {
        {** ist KEINE Rekursion -- nutze fileutil::find oder eigene Rekursion.}
        {glob {*.c *.h} mit Braces ist EIN Pattern mit Leerzeichen -- passt nicht. Ohne Braces: zwei Patterns.}
        {Grosse Verzeichnisse: glob laedt komplettes Listing -- bei tausenden Dateien teuer.}
        {Leerzeichen in Pfaden: Ergebnisliste ist korrekt; beim Weiterverarbeiten list-Kontext beachten.}
    }}
    {title "Hinweise" type list content {
        {Trennung von file normalize / file join: glob liefert die gematchten Namen, keine kanonischen Pfade.}
        {Windows vs Unix: Pfadtrenner platform-spezifisch -- file join nutzen statt manueller /.}
        {Sicherheit: niemals ungeprufte Wildcards aus Benutzereingaben direkt an glob -- Pfad einschraenken.}
    }}
}
