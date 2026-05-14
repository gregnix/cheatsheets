title    "Tcl Event Loop -- Cheat Sheet"
subtitle "after, vwait, update, fileevent, chan event -- Async ohne Threads"
sections {
    {title "Konzept" type table mono 0 content {
        {{Was}               {ein einziger Thread, kooperative Abarbeitung von Events}}
        {{Quellen}           {Timer (after), I/O (fileevent), GUI (Tk), Idle (after idle)}}
        {{Aktiv wenn}        {vwait laeuft  ODER  Tk-mainloop  ODER  update}}
        {{Inaktiv wenn}      {Skript laeuft synchronen Code  -- alles blockt}}
    }}
    {title "Timer -- after" type table mono 1 content {
        {{after MS}          {after 1000  -- BLOCKIERT 1s lang}}
        {{after MS SCRIPT}   {after 1000 myProc  -- nicht-blockierend, scheduled}}
        {{after idle SCRIPT} {wenn alles andere abgearbeitet ist}}
        {{after cancel ID}   {Timer abbrechen}}
        {{after info}        {Liste aller scheduleten Timer-IDs}}
    }}
    {title "after -- Beispiele" type code content {
        {# Synchron warten}
        {after 500   ;# blockiert 500ms}
        {# Asynchron schedulen}
        {set tid [after 1000 [list ping]]}
        {after cancel $tid    ;# Falls noch nicht gefeuert}
        {# Wiederkehrend (selbst neu schedulen)}
        "proc tick {} {"
        {    puts [clock format [clock seconds]]}
        {    after 1000 tick}
        "}"
        {tick   ;# startet die Schleife}
    }}
    {title "vwait -- bis Variable veraendert" type code content {
        {# Klassischer Idle-Wait}
        {vwait done}
        {# Wird durch beliebige Schreib-Op auf $done aufgewacht}
        {set ::done 1}
        {# Async-Pattern: Timer setzt Var}
        {after 5000 [list set ::done 1]}
        {vwait ::done}
        {# Endlos-Loop: vwait forever  (nie geschriebene Var)}
        {vwait forever}
    }}
    {title "update -- Eventloop einmal pumpen" type table mono 1 content {
        {{update}            {alle anstehenden Events einmal abarbeiten, dann zurueck}}
        {{update idletasks}  {nur Idle-Handler -- haeufig fuer Tk-Repaint NACH Aenderung}}
        {{Wann}              {in laenger laufenden synchronen Loops -- damit GUI reagiert}}
        {{Falle}             {update kann reentrant aufgerufen werden -- gefaehrlich}}
    }}
    {title "fileevent / chan event" type code content {
        {# Klassisch (8.x):}
        {fileevent $chan readable [list onRead $chan]}
        {fileevent $chan writable {}}
        {# chan event seit Tcl 8.5 verfuegbar (nicht erst 8.6+):}
        {chan event $chan readable [list onRead $chan]}
        {# WICHTIG: erst non-blocking machen}
        {chan configure $chan -blocking 0}
        {# Handler bekommt KEINE Args -- muss selbst chan kennen}
    }}
    {title "Idle Tasks" type code content {
        {# 'spaetestens wenn nichts wichtigeres laeuft'}
        {after idle [list updateStatus]}
        {# Tk-Repaint nach DOM-Aenderung}
        {.label configure -text "neu"; update idletasks}
        {# Multiple Idle-Handler werden FIFO-abgearbeitet}
    }}
    {title "Zusammenspiel mit GUI" type table mono 0 content {
        {{Tk laeuft}         {Tk startet implizite Eventloop -- vwait nicht noetig}}
        {{Skript ohne Tk}    {explizit vwait forever am Ende fuer Server/Daemon}}
        {{Lange Berechnung}  {update idletasks zwischendrin -- aber besser: in Coroutine + after idle}}
        {{Modal-Dialoge}     {tk_messageBox blockt eigentlich nur durch internes vwait}}
    }}
    {title "Coroutines + Eventloop" type code content {
        {# Coroutine als Reader-Loop}
        "proc reader {chan} {"
        {    chan configure $chan -blocking 0}
        "    while {![chan eof $chan]} {"
        {        set n [chan gets $chan line]}
        {        if {$n < 0} { yield; continue }}
        {        process $line}
        "    }"
        "}"
        {coroutine R reader $chan}
        {chan event $chan readable [list R]}
    }}
    {title "Reentranz / Schutz" type code content {
        {# Anti-reentrancy fuer GUI-Callbacks}
        "proc onClick {} {"
        {    if {$::busy} return}
        {    set ::busy 1}
        "    try {"
        {        doSomething}
        "    } finally {"
        {        set ::busy 0}
        "    }"
        "}"
    }}
    {title "Stolperfallen" type hint content {
        {after MS ohne SCRIPT BLOCKIERT  -- with SCRIPT ist asynchron. Beide Formen verwechseln ist klassischer Bug.}
        {update kann beliebigen Code erneut ausloesen (Reentrancy) -- Tk-Bindings, Timer, fileevent. Lieber update idletasks.}
        {vwait forever blockiert Skript-Ende -- in Tests vergessen heisst hangender Test-Run.}
        {fileevent + Blocking-Channel = Eventloop wird durch Read blockiert. IMMER -blocking 0 setzen.}
        {after cancel mit ungueltiger ID ist OK (silent), aber after cancel ohne ID ist Syntax-Fehler.}
    }}
}
