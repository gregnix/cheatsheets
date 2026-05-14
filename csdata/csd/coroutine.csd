title    "Tcl coroutine -- Cheat Sheet"
subtitle "Kooperative Multitasking-Routinen mit yield/yieldto/tailcall"
sections {
    {title "Konzept" type table mono 0 content {
        {{Was}               {Routine mit eigenem Stack, suspendierbar via yield}}
        {{Wo}                {Tcl 8.6+ -- coroutine, yield, yieldto, tailcall}}
        {{Vorteil}           {keine Threads, kein Mutex; sequentieller Code, asynchroner Ablauf}}
        {{Anwendung}         {Generatoren, State-Machines, Async I/O Wrapper}}
    }}
    {title "Grundlegende Befehle" type table mono 1 content {
        {{coroutine}         {coroutine NAME proc ?args?  -- erzeugt + startet}}
        {{yield}              {yield ?value?  -- aussetzen, Wert zurueckgeben}}
        {{yieldto}            {yieldto cmd ?args?  -- direkt anderen Befehl rufen}}
        {{tailcall}          {tailcall cmd  -- ohne neuen Frame  (auch in Coroutine)}}
        {{Wiederaufnahme}    {NAME ?value?  -- Coroutine ruft mit Resume-Wert}}
    }}
    {title "Generator -- naturals" type code content {
        "proc natGen {} {"
        {    set i 0}
        {    while {1} { yield [incr i] }}
        "}"
        {set first [coroutine naturals natGen]   ;# liefert SOFORT 1 -- Coro yielded vor Suspend}
        {puts $first       ;# 1}
        {puts [naturals]   ;# 2}
        {puts [naturals]   ;# 3}
        {# Alternative: bare 'yield' am Anfang priment auf "" und naturals liefert 1,2,3 ueber Aufrufe}
    }}
    {title "Werte hin und zurueck" type code content {
        "proc echoer {} {"
        "    while {1} {"
        {        set msg [yield]   ;# erster yield wartet, danach jedes Resume liefert msg}
        {        puts "got: $msg"}
        "    }"
        "}"
        {coroutine echo echoer   ;# Coro startet, hit set msg [yield] -> suspendiert}
        {echo "Hello"          ;# liefert "Hello" in $msg -> druckt "got: Hello"}
        {echo "Tcl"            ;# druckt "got: Tcl"}
    }}
    {title "Coroutine -- Lifecycle" type table mono 0 content {
        {{erstellen}         {coroutine NAME proc ARGS  -- proc startet sofort}}
        {{ersten yield}      {markiert "bereit fuer Resume"; Rueckgabewert wird Coroutine-Result}}
        {{naechste yield}    {jeder Aufruf NAME setzt fort, gibt naechsten yield-Wert}}
        {{Ende}              {proc kehrt natuerlich zurueck -> Coroutine wird zerstoert}}
        {{kuendigen}         {rename NAME ""  oder Coroutine endet selbst}}
    }}
    {title "Wahl: yield vs. yieldto" type table mono 0 content {
        {{yield ?val?}       {gibt val zurueck und wartet; Resume mit beliebigem Wert}}
        {{yieldto cmd args}  {ruft cmd direkt -- Resume-Wert ist cmd-Result}}
        {{Bsp yield}         {after 1000 [info coroutine]; yield   -- klassisches Sleep-1s-Idiom}}
        {{Bsp yieldto}       {yieldto puts "log"   -- ruft puts direkt im Coro-Kontext auf}}
    }}
    {title "Asynchrones I/O Pattern" type code content {
        "proc readLines {chan} {"
        {    fconfigure $chan -blocking 0}
        "    while {![eof $chan]} {"
        {        if {[gets $chan line] < 0} { yield; continue }   ;# nur EIN gets pro Iteration}
        {        process $line}
        "    }"
        "}"
        {# Resume durch fileevent}
        {coroutine reader readLines $sock}
        {fileevent $sock readable [list reader]}
    }}
    {title "Private Variablen (Coro-Locals)" type code content {
        "proc corovars {args} {"
        {    foreach var $args { lappend vars $var $var }}
        {    tailcall upvar #1 {*}$vars}
        "}"
        {# Lokale Vars im Coroutine-Frame teilen, von Hilfsprocs aus erreichbar}
        "proc init {} { corovars x y; set x 100; set y 200 }"
        "proc getx {} { corovars x; yield $x }"
    }}
    {title "Coroutine-Selbst-Referenz" type code content {
        {# Innerhalb der Coroutine: [info coroutine] -> eigener Name}
        {puts [info coroutine]}
        {# Coroutine kann sich selbst bei after registrieren:}
        {after 100 [info coroutine]}
        {yield  ;# wird von after wieder geweckt}
    }}
    {title "Stolperfallen" type hint content {
        {Coroutine laeuft auf EIGENEM Stack -- uplevel/upvar greift NICHT in den Aufrufer der Coroutine.}
        {coroutine NAME body ohne Wrapper-Proc nutzt globalen Scope -- Variablen leaken (set i in global!).}
        {Erstes yield gibt Wert als Coroutine-Resultat zurueck -- nicht erst beim 2. Aufruf.}
        {Coroutinen sind kein Threading: solange yield nicht erreicht wird, blockt der Hauptthread.}
        {info level zeigt 0 in Coroutine-Top -- die Coroutine ist Top eines neuen Stacks.}
    }}
}
