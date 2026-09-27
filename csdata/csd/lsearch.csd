title    "Tcl lsearch -- Cheat Sheet"
subtitle "Element in Liste suchen — Index, Wert, alle Treffer"
sections {
    {title "Grundform" type table mono 0 content {
        {{Form}              {lsearch ?-option …? list pattern}  1}
        {{Rückgabe}          {ein Index (0-basiert) oder -1; mit -all eine Liste von Indizes}}
        {{-inline}           {passendes Listenelement statt Index (leer wenn nichts)}}
        {{-all}              {alle passenden Indizes (Liste, ggf. leer)}}
        {{-not}              {invertiert: Elemente die nicht passen}}
    }}
    {title "Suchmodus (Muster)" type table mono 0 content {
        {{-exact}            {exakter Zeichenketten-Vergleich -- explizit nutzen}}
        {{-glob}             {wie string match -- ?, *, [...] -- DEFAULT-Modus von lsearch!}}
        {{-regexp}           {regexp-Syntax; -nocase wirkt mit -regexp}}
        {{-sorted}           {binäre Suche — Liste muss passend sortiert sein}}
        {{-bisect}           {nur mit -sorted: Einfügeposition statt Fund (Tcl 8.6+)}}
    }}
    {title "Vergleich bei -exact / -glob" type table mono 0 content {
        {{-ascii}            {Tcl-String/Codepoints (Default); Name "ascii" ist historisch}}
        {{-dictionary}       {Wörterbuch, Ziffernblöcke, oft „natürlicher“}}
        {{-nocase}           {Groß/Klein ignorieren (-exact, -glob, -sorted)}}
        {{-integer}          {pattern und Elemente als Ganzzahl (mit -exact)}}
        {{-real}             {Fließkomma (mit -exact)}}
    }}
    {title "Liste strukturiert" type table mono 1 content {
        {{-index}            {Wert aus Unterliste: Index oder Pfad z. B. end oder \"1 0\"}}
        {{-stride}           {Tcl 9.0: Bloecke wie lsort -stride; unter 8.6.18 unbekannt}}
        {{-start}            {Suche ab Index (inkl.)}}
    }}
    {title "-inline Kombinationen" type table mono 0 content {
        {{-inline -all}      {Liste aller passenden Elemente (Reihenfolge der Liste)}}
        {{-inline -not}      {ein Element das nicht passt (erstes); mit -all alle nicht passenden}}
        {{Tipp}              {ohne -inline: nur erster Treffer-Index (außer -all)}}
    }}
    {title "Beispiele" type code content {
        {lsearch {a b c} b}
        {lsearch -nocase -exact {Foo foo} FOO}
        {lsearch -glob -all {ab ac ad} a*}
        {lsearch -regexp -inline $list {^[0-9]+$}   ;# list KOMMT VOR pattern!}
        {lsearch -integer -sorted $sortedInts 42}
        {lsearch -sorted -bisect $sortedInts 7}
        {lsearch -index 1 {{a 1} {b 2} {c 2}} 2}
    }}
    {title "Hinweise" type list content {
        {Mit -sorted muss die Liste mit derselben Logik sortiert sein wie lsort (-integer, -dictionary, -real, -ascii, -nocase …).}
        {-bisect liefert die Position zum Einfügen unter Erhalt der Sortierung; Semantik siehe manpage lsearch.}
        {lsearch -stride: Tcl 9.0 (nicht 8.6.18); gleiche Idee wie lsort -stride (das gibt es schon in 8.6).}
        {-regexp: Klammern im Muster können Unterlisten in -inline -all erzeugen — siehe Tcl-Doku.}
    }}
}
