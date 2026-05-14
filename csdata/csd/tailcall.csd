title    "Tcl tailcall -- Cheat Sheet"
subtitle "Tcl 8.6+: letzter Befehl ersetzt den Aufruf -- kein wachsender Stack"
sections {
    {title "Syntax & Bedingung" type table mono 0 content {
        {{Form}              {tailcall cmd ?arg ...?}  1}
        {{Ort}               {nur als letzter Befehl in proc/lambda}}
        {{Version}           {ab Tcl 8.6}}
        {{Effekt}            {aktueller proc-Frame wird durch cmd ersetzt}}
        {{return}            {tailcall ersetzt return (kein doppeltes return)}}
    }}
    {title "Was tailcall tut" type hint content {
        {Kein zusätzlicher Stack-Rahmen: der laufende proc wird beendet und cmd läuft mit demselben Platz im Call-Stack weiter.}
        {Geeignet für Endrekursion und Delegation (anderer Befehl übernimmt).}
    }}
    {title "Einfache Beispiele" type code content {
        {proc q {} { puts "in q" }}
        {proc p {} { tailcall q }   ;# wie: return [q], aber ohne extra Frame}
        {# Fakultät endrekursiv (Akkumulator)}
        {proc tailfact {n {a 1}} { if {$n <= 1} { return $a }; tailcall tailfact [expr {$n-1}] [expr {$a * $n}] }}
        {# Zähler runter}
        {proc down {n} { if {$n <= 0} { return 0 }; tailcall down [expr {$n-1}] }}
    }}
    {title "Delegation" type table mono 1 content {
        {{namespace eval}    {tailcall namespace eval ::myns doit $x}}
        {{apply}             {tailcall apply {{a b} {expr {$a+$b}}} 1 2}}
        {{anderer proc}      {tailcall otherProc $a $b}}
        {{Objekt}            {tailcall $obj method {*}$args}}
        {{Namespace}         {tailcall löst cmd im aktuellen Namespace auf (siehe Manpage)}  0}
    }}
    {title "tailcall vs return" type table mono 0 content {
        {{return}            {return [foo]: foo läuft, dann zurück zum Aufrufer}}
        {{tailcall}          {tailcall foo: Aufrufer ruft faktisch foo auf}}
        {{Rekursion}         {return fact: n tiefe Frames; tailcall fact: O(1)}}
    }}
    {title "Typische Fehler" type table mono 0 content {
        {{nicht zuletzt}     {tailcall muss letzte Aktion sein (kein Code danach)}}
        {{in if-Zweig}       {beide Zweige: return ODER tailcall -- letzter Befehl je Zweig}}
        {{catch}             {nach tailcall kein weiterer Code im gleichen Block}}
    }}
    {title "Hinweise" type list content {
        {apply + tailcall: Lambda-Body darf tailcall nutzen (gleiche Regeln: letzter Befehl).}
        {Mit TclOO: Delegation oft über next oder forward; tailcall für expliziten Wechsel.}
        {Bei Coroutinen: Kontext beachten (gleiche Tcl-Regeln, aber Ablauf kann überraschen).}
        {Kein Ersatz für echten Compiler-Tail-Call in allen Fällen -- nur explizite Endrekursion.}
    }}
}
