title    "CSD-Format -- Meta-Cheat Sheet"
subtitle "Wie schreibe ich .csd-Dateien fuer das cheatsheet-Modul?"
sections {
    {title "Datei-Skelett" type code content {
        {title    "Mein Thema -- Cheat Sheet"}
        {subtitle "Ein-Zeilen-Untertitel"}
        "sections {"
        "    {title \"Sektion 1\" type table mono 0 content {"
        {        {{Begriff}  {Beschreibung}}}
        "    }}"
        "    {title \"Sektion 2\" type code content {"
        {        {set x 42}}
        "    }}"
        "}"
    }}
    {title "Sektion-Typen" type table mono 0 content {
        {{type table}        {Zwei-Spalten-Tabelle (Begriff + Beschreibung)}}
        {{type code}         {Code-Block (Mono-Font, kein Wrap)}}
        {{type list}         {Bullet-Punkte (kompakt)}}
        {{type hint}         {Stolperfallen / Warnungen (gelblich umrandet)}}
        {{type text}         {Fliesstext-Absatz}}
    }}
    {title "Tabelle -- Format" type code content {
        "{title \"Optionen\" type table mono 0 content {"
        {    {{-x}            {x-Position}}}
        {    {{-y}            {y-Position (Baseline!)}}}
        {    {{-width}        {Breite in pt}}}
        "}}"
        {# mono 0 = proportionale Schrift in beiden Spalten}
        {# mono 1 = Monospace in der rechten Spalte (fuer Code-Snippets)}
    }}
    {title "Tabelle -- pro-Zeile mono" type code content {
        {# Pro Zeile: optionaler dritter Wert 0/1 ueberschreibt section-mono}
        "{title \"Mix\" type table mono 0 content {"
        {    {{Text-Zeile}    {Beschreibung in proportional}}}
        {    {{Code-Zeile}    {set x 42}  1}}
        {    {{Hinweis}       {Erklaerung}  0}}
        "}}"
    }}
    {title "Code-Block" type code content {
        "{title \"Beispiel\" type code content {"
        {    {set x 42}}
        {    {puts $x}}
        "}}"
        {# Jede Zeile in eigenen Klammern  {...}  ODER  "..."}
        {# Das ist der einzige Inhalts-Typ wo Whitespace erhalten bleibt}
    }}
    {title "Goldene Regel: Klammer-Idiom" type table mono 0 content {
        {{{...} (Braces)}    {Nutze fuer Zeilen mit BALANCIERTEN Klammern}}
        {{"..." (Quotes)}    {Nutze fuer Zeilen mit UNBALANCIERTEN Klammern}}
        {{Faustregel}        {Endet die Tcl-Code-Zeile mit  {  oder  }  alleine -> "..." nutzen}}
        {{Sub-Subbed}        {In "..." muessen $-Vars und [...] mit \\$ bzw. \\[ escaped werden}}
    }}
    {title "Multi-Line Tcl-Code -- RICHTIG" type code content {
        {# So wird ein foreach-Block korrekt gerendert UND ist kopierbar:}
        "\"foreach x \\$liste {\""
        {{    puts $x}}
        "\"}\""
        {# In der CSD-Datei steht das so:}
        {#   "foreach x $liste {"}
        {#   {    puts $x}}
        {#   "}"}
    }}
    {title "Multi-Line Tcl-Code -- FALSCH" type code content {
        {# DIESES Pattern ist KAPUTT  -- bitte nie wieder so:}
        {#   {foreach x $liste {}}
        {#   {    puts $x}}
        {#   {}}}
        {# Sieht aus wie ein Block, ist aber 3 unabhaengige}
        {# Tcl-Statements mit leeren Bodies. Beim Kopieren laeuft}
        {# der Code NICHT.}
    }}
    {title "Backslash am Zeilenende" type code content {
        {# Verboten: Backslash-Continuation in Code-Zeilen}
        {# Tcl-List-Parser sieht  \}  als escapten Brace -> kein Close}
        {# Stattdessen entweder:}
        {# 1) Alles in EINE Zeile zusammenziehen}
        {# 2) "..."-Idiom verwenden}
        {# 3) Kommentar in normalem Tcl-Kommentar }
    }}
    {title "Hint-Sektion (Stolperfallen)" type code content {
        "{title \"Stolperfallen\" type hint content {"
        {    {Tipp 1: kurz, eine Zeile, Punkt am Ende.}}
        {    {Tipp 2: keine Code-Beispiele -- nur Prosa.}}
        {    {Tipp 3: 4-6 Stolperfallen reichen meist aus.}}
        "}}"
    }}
    {title "Render-Workflow" type code content {
        {# Lokal rendern}
        {tclsh app/csd_to_pdf.tcl mein-thema.csd}
        {# HTML + Index aktualisieren}
        {tclsh app/csd_to_html.tcl}
        {# Ausgabe:}
        {#   out/pdf/mein-thema.pdf}
        {#   out/html/mein-thema.html}
        {#   out/html/index.html  (alle .csd-Dateien gelistet)}
    }}
    {title "Sektions-Schluss" type table mono 0 content {
        {{Verbreitete Stolperfallen} {Sektion am Ende fixiert die wichtigsten Fehlerquellen}}
        {{Anzahl Sektionen}   {7-12 fuer 1 Seite, 12-18 fuer 2 Seiten}}
        {{Hint mit 4-6 Eintraegen} {bewaehrt fuer Stolperfallen-Sektion}}
        {{Beispiele}          {1-3 vollstaendige Code-Snippets sind ueblich}}
    }}
    {title "Stolperfallen" type hint content {
        {Backslash-Continuation \\ am Zeilenende in Code-Sektionen bricht den Parser. Lieber lange Zeilen.}
        {Multi-Line Tcl-Code: NIE  {... {}  +  {}}  -- IMMER  "... {"  +  {...}  +  "}".}
        {Innerhalb "..." muessen $ und [ als \\$ und \\[ escaped werden, sonst werden sie substituiert.}
        {title-Wert mit Sonderzeichen: in "..." schreiben, nicht in {...} -- Lesbarkeit + Subst-Kontrolle.}
        {tabular mono 1 ist NICHT Mono fuer Spalte 1 (Begriff) -- nur fuer Spalte 2 (Code-Snippet rechts).}
    }}
}
