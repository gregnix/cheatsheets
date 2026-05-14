title    "Tcl lsort -- Cheat Sheet"
subtitle "Listen sortieren — Vergleich, Schlüssel, eindeutig, Index"
sections {
    {title "Grundform" type table mono 0 content {
        {{Form}              {lsort ?-option …? list}  1}
        {{-increasing}       {aufsteigend (Default)}}
        {{-decreasing}       {absteigend}}
        {{-unique}           {alle Duplikate entfernen (Sortierung macht sie ohnehin adjazent)}}
        {{-indices}          {sortierte Reihenfolge als Indizes der Originalliste}}
    }}
    {title "Vergleichsarten" type table mono 0 content {
        {{-ascii}            {Byteweise (Default)}}
        {{-dictionary}       {natürliche Reihenfolge, Ziffernblöcke, oft für UI-Text}}
        {{-nocase}           {bei -ascii/-dictionary: Groß/Klein ignorieren}}
        {{-integer}          {numerisch ganzzahlig}}
        {{-real}             {numerisch Gleitkomma}}
        {{-command}          {Vergleich durch Callback: siehe unten}  1}
    }}
    {title "Callback {-command}" type table mono 0 content {
        {{Signatur}          {proc vergleicht zwei Elemente a b}  1}
        {{Rückgabe}          {-1 wenn a<b, 0 gleich, 1 wenn a>b}}
        {{apply}             {-command {apply {{a b} {string compare $a $b}}}  -- Lambda als Callback}  1}
        {{Hinweis}           {langsamer als eingebaute -integer/-dictionary …}}
    }}
    {title "Schlüssel & Blöcke" type table mono 1 content {
        {{-index}            {Sortierschlüssel: Index 0, 1 … oder Pfad \"1 0\" in Unterlisten}}
        {{-stride}           {Liste als Blöcke fester Länge; Sortierung pro Block}}
        {{Beispiel}          {-stride 2: Paare {key val key val …} sortiert nach key}  0}
    }}
    {title "Weitere Optionen" type table mono 0 content {
        {{-shuffle}          {zufällige Permutation (Fisher–Yates)}}
        {{-unique}           {alle Duplikate (lsort sortiert + dedupliziert in einem Schritt)}}
        {{-indices}          {Ergebnis ist Indexliste — Original unverändert nutzbar}}
    }}
    {title "Beispiele" type code content {
        {lsort -integer {10 2 33}}
        {lsort -real {3.1 10 2.5}}
        {lsort -dictionary {item10 item2 item1}}
        {lsort -nocase -dictionary {B a C}}
        {lsort -index 1 {{x 3} {y 1} {z 2}}}
        {lsort -stride 2 {2 b 1 a 3 c}}
        {lsort -indices -integer {10 2 33}}
        {lsort -unique -integer {3 1 2 1 3}   ;# -> {1 2 3} -- KEIN doppeltes lsort noetig}
        {lsort -command {apply {{a b} {string compare $a $b}}} $list}
        {lsort -shuffle {a b c d}}
    }}
    {title "Hinweise" type list content {
        {lsearch -sorted und lsort müssen dieselben Vergleichsoptionen verwenden (-integer, -dictionary, -real, -ascii, -nocase …).}
        {-unique entfernt ALLE Duplikate -- lsort sortiert in einem Durchgang, sodass Duplikate adjazent werden und sofort entfernt sind. KEIN Vorsortieren noetig.}
        {-shuffle: keine zusätzliche Sortieroption nötig; liefert eine zufällige Reihenfolge.}
    }}
}
