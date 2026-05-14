title    "Tk after, update, wait -- Cheat Sheet"
subtitle "Eventloop -- verzoegern, Events, blockieren, Idle"
sections {
    {title "after" type table mono 0 content {
        {{Form}              {after ms ?script?}  1}
        {{ohne script}       {after ms -- blockiert ms Millisekunden (OS-Sleep, KEINE Event-Verarbeitung)}}
        {{mit script}        {nach ms wird script in Eventloop geplant}}
        {{cancel}            {after cancel id -- Timer abbrechen}  1}
        {{info}              {after info id -- wartendes Script anzeigen}}
    }}
    {title "after idle" type table mono 0 content {
        {{Form}              {after idle script}  1}
        {{Bedeutung}         {laeuft wenn Eventloop "idle" ist -- nach aktuellen Events}}
        {{id}                {Rueckgabe wie bei after -- cancel moeglich}}
    }}
    {title "sleep (kein Kern-Befehl)" type table mono 0 content {
        {{Warte ms}          {after ms -- ohne Script blockiert den Interpreter}}
        {{Warte s}           {Sekunden: ms=1000*s dann after ms; oder exec sleep unter Unix}}
        {{Hinweis}           {lange blockieren: UI friert ein -- besser after + Script}}
    }}
    {title "update" type table mono 1 content {
        {{update}            {verarbeitet alle pending Events -- vorsicht: Reentrancy}}
        {{update idletasks}  {nur Idler/Geometrie -- oft sicherer vor draw/export}}
        {{Hinweis}           {in Event-Handlern sparsam -- Endlosschleifen moeglich}  0}
    }}
    {title "vwait" type table mono 0 content {
        {{Form}              {vwait varName}  1}
        {{Bedeutung}         {Eventloop laeuft weiter; blockiert nur den aufrufenden Proc bis Variable beschrieben wird}}
        {{Variable}          {muss NICHT existieren -- vwait wartet auch auf erste Zuweisung}}
        {{Events}            {Timer, I/O, GUI feuern WAEHREND vwait -- nicht blockiert!}}
        {{Risiko}            {Reentrancy -- Callbacks koennen stapeln waehrend vwait aktiv ist}}
    }}
    {title "tkwait" type table mono 1 content {
        {{visibility}        {tkwait visibility .w -- Fenster sichtbar}}
        {{variable}          {tkwait variable v -- wie vwait, Tk-Variante}}
        {{window}            {tkwait window .w -- Fenster zerstoert}}
        {{Events}            {wie vwait: Eventloop laeuft weiter, nur Caller-Proc wartet}}
    }}
    {title "Was vwait/tkwait WIRKLICH tun" type list content {
        {Sie BLOCKIEREN nicht den Interpreter -- sie treten in die Eventloop ein.}
        {Andere Events (after-Timer, file events, Tk-Events) werden waehrenddessen VERARBEITET.}
        {Nur der aufrufende Proc wartet -- der Rest der Anwendung laeuft normal.}
        {Reentrancy ist das wahre Risiko: Event-Handler koennen feuern und ihrerseits vwait aufrufen.}
    }}
    {title "Beispiele" type code content {
        {after 1000 { puts "spaeter" }}
        {set id [after 5000 bell]; after cancel $id}
        {update idletasks}
        {# Modal-Pattern: wartet auf Button-Klick, GUI bleibt responsive}
        {set ::done 0}
        {ttk::button .b -text OK -command { set ::done 1 }; pack .b}
        {vwait ::done   ;# GUI laeuft weiter, andere Buttons reagieren}
        {puts "weiter nach OK-Klick"}
    }}
    {title "Hinweise" type list content {
        {Event-Reihenfolge: after-Scripts laufen eingereiht -- nicht parallel zu Tcl-Threads.}
        {Verschachteltes vwait: in einem Event-Handler ein zweites vwait -> Stack-Eintrag, beide warten gleichzeitig.}
        {canvas/pdf4tcl: vor Export oft update idletasks -- damit Geometrie aktuell ist.}
        {update vs update idletasks: idletasks nur Geometry/Display-Refresh, kein User-Event-Polling.}
    }}
}
