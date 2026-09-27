title    "Tcl lmap -- Cheat Sheet"
subtitle "Liste abbilden — Tcl 8.6+"
sections {
    {title "Syntax" type table mono 0 content {
        {{Form}              {lmap varlist1 list1 ?varlist2 list2 …? script}  1}
        {{Mehrere var}       {lmap {a b} {1 x 2 y} { expr {$a + [string length $b]} }   ;# flache Liste!}  1}
        {{Ergebnis}          {neue Liste, gleiche Länge (sofern kein continue)}}
        {{Version}           {ab Tcl 8.6}}
    }}
    {title "Steuerung im script" type table mono 0 content {
        {{continue}          {Element auslassen — kürzere Ergebnisliste}}
        {{break}             {Schleife abbrechen — unvollständige Liste}}
        {{return}            {verlaesst die UMGEBENDE proc -- NICHT nur lmap. break/continue fuer lmap-Kontrolle}}
    }}
    {title "lmap vs foreach" type table mono 0 content {
        {{foreach}           {Seiteneffekte; letzte Expr wird nicht gesammelt}}
        {{lmap}              {funktional: Rückgabe = neue Liste (letzte Expr)}}
        {{Geschwindigkeit}   {ähnlich foreach — kein magischer Speed-Gewinn}}
    }}
    {title "Mehrere Variablen" type table mono 0 content {
        {{Paare}             {lmap {k v} {a 1 b 2 c 3} script -- 3 Iterationen: k=a v=1; k=b v=2; k=c v=3}  1}
        {{Padding}           {Elementanzahl nicht teilbar -- fehlende Werte werden zu "" (wie foreach), KEIN Fehler}}
        {{Spalten}           {zwei Listen: lmap x $L1 y $L2 {list $x $y}  -- wie foreach}}
    }}
    {title "Beispiele" type code content {
        {lmap x {1 2 3} { expr {$x * 2} }   ;# -> 2 4 6}
        {lmap {a b} {1 x 2 y} { expr {$a + [string length $b]} }   ;# -> 2 3}
        {lmap line [split $data \n] {string trim $line}}
        {lmap x {1 2 3 4} { if {$x % 2} { continue }; set x }  ;# nur gerade}
        {lmap w [info commands] { string match tcl_* $w }}
        {lmap x {1 2} y {a b} {list $x $y}   ;# zwei Listen -> {1 a} {2 b}}
    }}
    {title "Typische Fehler" type hint content {
        {lmap mit mehreren varlist/list-Paaren wie foreach -- nicht nur eine flache Liste.}
        {Sehr große listen: Ergebnisliste vollständig im Speicher — bei Millionen Einträgen Strategie überdenken.}
    }}
    {title "Hinweise" type list content {
        {Mit mehreren Variablen: list muss Elemente passend zur Var-Anzahl haben (z. B. Paare aus dict oder interleave).}
        {Sehr große Listen: wie foreach — Speicher für die Ergebnisliste; ggf. Streaming mit coroutine/Generator.}
        {Debugging: puts in lmap-Body zeigen pro Element — wie bei foreach.}
    }}
}
