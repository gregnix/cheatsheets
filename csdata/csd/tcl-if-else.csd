title    "Tcl if / elseif / else -- Cheat Sheet"
subtitle "Bedingungen — Ausdruck, Blöcke, then"
sections {
    {title "Syntax" type table mono 1 content {
        {{Form}              {if expr1 ?then? body1 elseif expr2 body2 … ?else? ?bodyN?}}
        {{ohne then}         {if {$x > 0} { … } elseif {$x < 0} { … } else { … }}}
        {{then}              {optional Schlüsselwort then vor Body}  0}
    }}
    {title "expr" type table mono 0 content {
        {{Bedingung}         {expr1 ist ein Ausdruck — IMMER in { } um doppelte Substitution zu vermeiden}}
        {{$x}                {Variablen in expr: if {$a < $b} ... -- $-Subst macht expr selbst}  1}
        {{Wahrheit}          {Zahl != 0 = wahr; nur true/false/yes/no/on/off als Booleans gueltig}}
    }}
    {title "else / elseif" type table mono 0 content {
        {{elseif}            {beliebig viele elseif-Zweige}}
        {{else}              {letzter Zweig — optional}}
        {{Reihenfolge}       {von oben nach unten — erster zutreffender Zweig}}
    }}
    {title "Stil" type table mono 0 content {
        {{ein Zeiler}        {if {$x} then {foo} else {bar}}}
        {{mehrzeilig}        {geschweifte Körper pro Zweig}}
        {{return}            {if als letzte Anweisung in proc: return-Wert}}
    }}
    {title "Beispiele" type code content {
        {if {$x > 0} { puts positive } elseif {$x < 0} { puts negative } else { puts zero }}
        {if {$a eq $b} { set same 1 } else { set same 0 }}
        {if {[string is integer -strict $x]} { incr x }}
    }}
    {title "Typische Fehler" type hint content {
        {Vergleich mit == fuer Strings -- bei Strings IMMER eq/ne (== konvertiert zu Zahl wenn moeglich). `=` ist KEIN Tcl-Operator.}
        {Geschweifte Klammern: Body muss EIN Wort sein -- { ... } gruppiert mehrere Befehle zu einem Wort. Ohne {} muesste die ganze if-Zeile in einer Tcl-Zeile stehen.}
    }}
    {title "Hinweise" type list content {
        {switch ist oft lesbarer bei vielen konstanten Fällen — siehe Tcl-Doku switch.}
        {try/finally (Tcl 8.6+): für Cleanup unabhängig vom Zweig.}
    }}
}
