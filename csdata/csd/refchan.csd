title    "Tcl refchan -- Cheat Sheet"
subtitle "Reflected Channels: Tcl-implementierte Channels via chan create"
sections {
    {title "Konzept" type table mono 0 content {
        {{Was}               {Channel mit Tcl-Code als Backend (statt C-Code)}}
        {{Wozu}              {custom I/O, Logging-Wrapper, In-Memory-Channels, Mock-Channels}}
        {{Tcl-Version}       {Tcl 8.5+ -- chan create / chan postevent}}
        {{Verwandt}          {transchan (8.6+) -- Channel-Transformation}}
    }}
    {title "Aufruf" type code content {
        {# chan create MODE CMDPREFIX -> $chan-Name}
        {set ch [chan create {read write} myHandler]}
        {# MODE: Liste mit "read" und/oder "write"}
        {# CMDPREFIX: Tcl-Befehl, dem subcommand-Args angehaengt werden}
    }}
    {title "Pflicht-Subcommands" type table mono 1 content {
        {{initialize}        {{cmd ch mode}  -- gibt Liste unterstuetzter Subcmds}}
        {{finalize}          {{cmd ch}  -- close-Hook, Cleanup}}
        {{watch}             {{cmd ch eventspec}  -- fileevent registriert sich}}
        {{read}              {{cmd ch count}  -- nur wenn read im MODE}}
        {{write}             {{cmd ch data}  -- nur wenn write im MODE}}
    }}
    {title "Optionale Subcommands" type table mono 1 content {
        {{seek}              {{cmd ch offset base}  -- Position aendern}}
        {{cget}              {{cmd ch option}  -- Custom-Option lesen}}
        {{cgetall}           {{cmd ch}  -- alle Custom-Options}}
        {{configure}         {{cmd ch option value}  -- Custom-Option setzen}}
        {{blocking}          {{cmd ch mode}  -- blocking-State}}
        {{truncate}          {{cmd ch length}  -- Truncate-Hook}}
    }}
    {title "Skelett-Handler" type code content {
        "proc myHandler {cmd args} {"
        "    switch $cmd {"
        {        initialize  { return {initialize finalize watch read write} }}
        {        finalize    { return }}
        {        watch       { ::dispatch [lindex $args 0] [lindex $args 1] }}
        {        read        { ::myRead [lindex $args 0] [lindex $args 1] }}
        {        write       { ::myWrite [lindex $args 0] [lindex $args 1] }}
        "    }"
        "}"
    }}
    {title "Beispiel: String-Channel" type code content {
        {# Channel der Daten in Variable schreibt / liest}
        {namespace eval ::strchan { variable buffers }}
        "proc ::strchan::handler {cmd args} {"
        {    variable buffers}
        "    switch $cmd {"
        {        initialize { return {initialize finalize read write watch} }}
        {        finalize   { unset -nocomplain buffers([lindex $args 0]) }}
        {        write      { append buffers([lindex $args 0]) [lindex $args 1] }}
        {        read       { return [readChunk [lindex $args 0] [lindex $args 1]] }}
        {        watch      { }}
        "    }"
        "}"
        {set ch [chan create {read write} ::strchan::handler]}
        {puts $ch "Hello reflected channel"}
        {flush $ch}
    }}
    {title "Read/Write-Semantik" type table mono 0 content {
        {{read return}       {Bytes (max count) ODER leer (= EOF); FEHLER via throw/error}}
        {{write return}      {Anzahl tatsaechlich geschriebener Bytes (= input length normalerweise)}}
        {{Async-Read}        {throw EAGAIN (POSIX-Code) -> "noch keine Daten", Eventloop fragt spaeter}}
        {{Empty Write}       {OK -- darf einfach 0 zurueckgeben}}
        {{Encoding}          {Reflected-Channel arbeitet auf BYTES -- Encoding-Layer ist davor}}
        {{Fehler-Idiom}      {throw {POSIX EAGAIN} "would block"   oder   error "I/O error"}}
    }}
    {title "Events ausloesen" type code content {
        {# Im Handler: chan postevent meldet "Daten da" / "kann schreiben"}
        {chan postevent $ch read    ;# fileevent readable feuert}
        {chan postevent $ch write   ;# fileevent writable feuert}
        {# nur wenn watch read/write angefordert wurde}
    }}
    {title "Wahl-Hilfe" type table mono 0 content {
        {{In-Memory I/O}     {refchan + Buffer-Variable (z.B. fuer Tests)}}
        {{Logging-Tap}       {transchan davor schalten -- siehe chan push}}
        {{Mock fuer Tests}   {refchan ersetzt echten Socket im Test}}
        {{Custom Protocol}   {refchan + Worker-Coroutine = sauber kapselbar}}
        {{Performance}       {refchan ist langsamer als nativer C-Channel -- nicht fuer Hochlast}}
    }}
    {title "Lifecycle" type code content {
        {# Standard-Channel-API funktioniert auf refchan:}
        {set ch [chan create {read write} myHandler]}
        {chan configure $ch -encoding utf-8 -translation lf}
        {puts $ch "Hello"; flush $ch}
        {set data [read $ch]}
        {chan close $ch    ;# triggert finalize-Subcommand}
    }}
    {title "Stolperfallen" type hint content {
        {initialize MUSS Liste mit ALLEN unterstuetzten Subcmds zurueckgeben -- sonst spaetere Fehler.}
        {watch ohne chan postevent: fileevent registriert, aber feuert NIE -- Eventloop blockt scheinbar.}
        {read im Async-Mode: throw {POSIX EAGAIN} signalisiert "nichts da, spaeter fragen" -- NICHT als leeren String + Marker.}
        {finalize wird NICHT garantiert bei Crash gerufen -- Cleanup im Test-Teardown nochmal explizit.}
        {transchan (chan push) ist EIGENES Konzept -- transformiert Bytes (z.B. Compress, Crypto), nicht zu verwechseln.}
    }}
}
