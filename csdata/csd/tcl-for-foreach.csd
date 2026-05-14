title    "Tcl for & foreach -- Cheat Sheet"
subtitle "Schleifen — Listen, Mehrfachvariablen, Steuerung"
sections {
    {title "for" type table mono 0 content {
        {{Form}              {for start test next body}  1}
        {{start}             {Initialisierung — oft set i 0}}
        {{test}              {Bedingung -- wie expr; LEER wirft Syntax-Error (expr {} ist invalid), 1/0 oder Vergleich noetig}}
        {{next}              {Nach jedem Durchlauf — oft incr i}}
    }}
    {title "foreach" type table mono 1 content {
        {{Form}              {foreach varName list ?varName list …? script}}
        {{mehrere Var}       {foreach {a b} {1 x 2 y} { ... } -- flache Liste! 2 Vars verbrauchen pro Iteration 2 Elemente}}
        {{Rückgabe}          {leer}  0}
    }}
    {title "Steuerung im script" type table mono 0 content {
        {{break}             {Schleife abbrechen}}
        {{continue}          {nächste Iteration}}
        {{return}            {proc verlassen — bricht auch Schleife}}
    }}
    {title "for vs foreach" type table mono 0 content {
        {{foreach}           {über bestehende Liste — idiomatisch in Tcl}}
        {{for}               {Zähler, komplexe Bedingung, mehrere Schritte}}
        {{while}             {Alternative wenn nur Bedingung zählt}}
    }}
    {title "foreach — Variante" type table mono 0 content {
        {{ein Var}           {foreach x $list script — ein Element pro Schritt}}
        {{mehrere}           {foreach {k v} [array get arr] script}}
        {{dict}              {dict for {k v} $d script — oft besser als foreach}}
    }}
    {title "Beispiele for" type code content {
        {for {set i 0} {$i < 10} {incr i} { puts $i }}
        {for {set i 0} {$i < [llength $list]} {incr i} { lindex $list $i }}
    }}
    {title "Beispiele foreach" type code content {
        {foreach w [winfo children .] { destroy $w }}
        {foreach {a b} {1 x 2 y} { puts "$a -> $b" }   ;# flache Liste! 2 Iter: a=1 b=x, dann a=2 b=y}
        {foreach line [split $data \n] { process $line }}
    }}
    {title "Hinweise" type list content {
        {foreach: Liste wird nicht „live“ geändert — Kopie-Verhalten bei großen Daten beachten.}
        {Tcl 8.6+: lmap wie foreach, aber sammelt Rückgaben — siehe lmap-Cheat-Sheet.}
        {for: test ist expr-Kontext -- expr automatisch angewandt, KEIN expr-Wrapper noetig; Bedingung in { } mit $-Vars.}
    }}
}
