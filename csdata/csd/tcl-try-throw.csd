title    "Tcl try & throw -- Cheat Sheet"
subtitle "Exceptions — on, trap, finally (Tcl 8.6+)"
sections {
    {title "try — Syntax" type table mono 0 content {
        {{Form}              {try body ?handler …? ?finally script?}  1}
        {{body}              {wird zuerst ausgeführt}}
        {{Ergebnis}          {Rückgabe von body oder vom passenden Handler}}
    }}
    {title "finally — eigene Klausel" type table mono 0 content {
        {{Form}              {finally script — immer letzter Block nach try}  1}
        {{ohne Handler}      {try body finally script — nur body, dann finally}  1}
        {{mit Handler}       {try body on … finally script — Handler, dann finally}  1}
        {{Ablauf}            {finally läuft immer — ok, error, return, break, continue}}
        {{Rückgabe}          {Wert von body/Handler bleibt; finally nur Seiteneffekt}}
        {{Fehler}            {Fehler in finally: neuer Fehler; Altstatus unter -during}}
    }}
    {title "finally — Beispiele" type code content {
        {try { puts "arbeit" } finally { puts "aufraeumen" }}
        {set f [open $path w]; try { puts $f "x" } finally { close $f }}
        {try { return 42 } finally { set ::cleanup 1 }}
    }}
    {title "Handler: on" type table mono 0 content {
        {{Form}              {on code variableList script}  1}
        {{code}              {0 ok, 1 error, 2 return, 3 break, 4 continue — oder Zahl}}
        {{variableList}      {bis zu zwei Namen: Ergebnis, options-Dict}}
        {{on error}          {entspricht trap mit leerem Muster}}
    }}
    {title "Handler: trap" type table mono 0 content {
        {{Form}              {trap pattern variableList script}  1}
        {{pattern}           {Präfix von -errorcode; Wortanzahl wie bei pattern}}
        {{POSIX}             {z. B. trap {POSIX ENOENT} …}}
        {{Reihenfolge}       {erster passender Handler — on error verdeckt spätere trap}}
    }}
    {title "throw" type table mono 0 content {
        {{Form}              {throw type message}  1}
        {{type}              {Liste von Wörtern — wird zu -errorcode (Präfix)}}
        {{message}           {Text für den Menschen; -errorInfo / Anzeige}}
        {{Konvention}        {von allgemein nach spezifisch}}
    }}
    {title "try vs catch" type table mono 0 content {
        {{catch}             {fängt alles; manuell return-Code prüfen}}
        {{try}               {strukturiert: on/trap/finally}}
        {{throw}             {passt zu trap nach errorcode-Präfix}}
    }}
    {title "Beispiele try mit Handler" type code content {
        {try { set f [open $path r] } finally { catch {close $f} }}
        {try { risky } on error {msg opts} { puts $msg; return -options $opts -level 0 -code error $msg }}
        {try { open $f r } trap {POSIX ENOENT} {} { puts "fehlt" } finally { puts "immer" }}
    }}
    {title "Beispiele throw" type code content {
        {throw {MYAPP BADINPUT} {ungültige Eingabe}}
        {throw {ARITH DIVZERO} {divide by zero}}
    }}
    {title "Hinweise" type list content {
        {finally steht syntaktisch am Ende von try — nach allen on/trap-Blöcken; siehe try(n).}
        {finally läuft auch bei return/break/continue aus body oder Handler — dann erst Rückgabe sichtbar.}
        {Fehler im Handler oder in finally: ursprünglicher Status unter -during im neuen Fehler.}
        {Handler-Script „-“: wie bei switch — nächsten Handler ausführen.}
        {Ohne Tcl 8.6: catch + return -code error als grober Ersatz.}
    }}
}
