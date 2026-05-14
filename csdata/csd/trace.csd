title    "Tcl trace -- Cheat Sheet"
subtitle "Variable-, Command- und Execution-Traces"
sections {
    {title "Drei Trace-Familien" type table mono 0 content {
        {{trace add variable} {Reaktion auf Lesen/Schreiben/Unset}}
        {{trace add command}  {Reaktion auf Rename/Delete eines Befehls}}
        {{trace add execution} {Reaktion auf Aufruf, Ende oder VM-Schritte}}
        {{trace remove}       {Trace wieder entfernen}}
        {{trace info}         {Aktive Traces auflisten}}
    }}
    {title "Variable-Trace -- Operationen" type table mono 0 content {
        {{read}              {bei Lesezugriff -- BEVOR Wert zurueckkommt}}
        {{write}             {bei Schreibzugriff -- NACH set, kann Wert aendern}}
        {{unset}             {bei unset -- nach dem Loeschen}}
        {{array}             {beim Zugriff auf Gesamt-Array (z.B. parray)}}
    }}
    {title "Variable-Trace -- Syntax" type code content {
        {trace add variable varName ops callback}
        {# ops ist eine Liste: {read write unset array}}
        {trace add variable x write myCallback}
        {trace add variable x {read write unset} myCallback}
    }}
    {title "Callback-Signatur" type code content {
        "proc tracer {varName elemName op} {"
        {    # varName: Name der Variable (oder Array)}
        {    # elemName: Element-Index (leer wenn skalar)}
        {    # op: read | write | unset | array}
        {    upvar 1 $varName var}
        {    puts "$op auf $varName = $var"}
        "}"
    }}
    {title "Beispiel: Logging" type code content {
        "proc logChange {var elem op} {"
        {    upvar 1 $var v; puts "$op: $var = $v"}
        "}"
        {trace add variable counter write logChange}
        {set counter 5      ;# -> "write: counter = 5"}
        {incr counter       ;# -> "write: counter = 6"}
    }}
    {title "Beispiel: Lazy Init" type code content {
        "proc lazyInit {name elem op} {"
        {    upvar 1 $name v; set v "berechnet zur Laufzeit"}
        {    trace remove variable $name read lazyInit}
        "}"
        {trace add variable cache read lazyInit}
        {puts $cache  ;# triggert lazyInit, dann normaler Wert}
    }}
    {title "Command-Trace" type table mono 0 content {
        {{rename}            {wenn Befehl umbenannt wird}}
        {{delete}            {wenn Befehl geloescht wird (rename "" oder Namespace weg)}}
        {{Aufruf}            {trace add command CMD {rename delete} CB}}
    }}
    {title "Execution-Trace" type table mono 0 content {
        {{enter}             {beim Aufruf -- vor Ausfuehrung}}
        {{leave}             {beim Verlassen -- nach Rueckgabe}}
        {{enterstep}         {bei jedem Sub-Befehl im Body}}
        {{leavestep}         {nach jedem Sub-Befehl}}
        {{Aufruf}            {trace add execution proc1 {enter leave} CB}}
    }}
    {title "trace info / remove" type code content {
        {trace info variable myvar  ;# liste aller Traces}
        {trace info command myproc}
        {trace info execution myproc}
        {trace remove variable myvar write myCallback}
    }}
    {title "Stolperfallen" type hint content {
        {Reentrancy: write-Trace, der die getracede Variable wieder setzt, kann rekursieren. Tcl schuetzt teilweise mit -recursion-Begrenzung, aber pragma vermeiden (z.B. via flag-Variable).}
        {Trace-Fehler propagieren als Tcl-Fehler beim Lese-/Schreibzugriff -- mit catch absichern.}
        {array trace feuert bei Gesamt-Array-Operationen, NICHT bei Element-Zugriff (dafuer write+elemName).}
        {execution enterstep ist sehr feinkoernig -- kann Performance massiv druecken.}
    }}
}
