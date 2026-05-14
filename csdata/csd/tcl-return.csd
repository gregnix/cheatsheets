title    "Tcl return -- Cheat Sheet"
subtitle "Rückgabe, -code, -level, Abbruch aus proc"
sections {
    {title "Syntax" type table mono 0 content {
        {{Form}              {return ?-option value …? ?result?}  1}
        {{Default}           {return oder return $wert — normales Ergebnis}}
        {{proc}              {return beendet den proc und liefert Wert an Aufrufer}}
    }}
    {title "Optionen (-code)" type table mono 0 content {
        {{-code ok}          {0 — Erfolg (Default)}}
        {{-code error}       {1 — Fehler; result ist Fehlermeldung}}
        {{-code return}      {2 — verschachtelter return}}
        {{-code break}       {3 — wie break aus Schleife}}
        {{-code continue}    {4 — wie continue}}
    }}
    {title "Weitere Optionen" type table mono 0 content {
        {{-level}            {wie viele Ebenen beim -code return zurück}}
        {{-options}          {Dict an den Aufrufer -- z.B. fuer try/catch}}
        {{-errorcode}        {return -errorcode CODE  -- setzt errorCode-Variable (mit -code error)}}
        {{-errorinfo}        {return -errorinfo INFO  -- setzt errorInfo-Stacktrace (mit -code error)}}
        {{Hinweis}           {in Skripten außerhalb proc: return verlässt ggf. ganzes Skript}}
    }}
    {title "Beispiele" type code content {
        {proc doppelt {x} { return [expr {$x * 2}] }}
        {return -code error "geht nicht"}
        {return -code break}
    }}
    {title "Hinweise" type list content {
        {tailcall: ersetzt den Aufruf — kein return nötig (siehe tailcall-Cheat-Sheet).}
        {catch fängt return -code error; try/on error ebenfalls.}
    }}
}
