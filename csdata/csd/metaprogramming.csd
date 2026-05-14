title    "Tcl Metaprogramming -- Cheat Sheet"
subtitle "Code als Daten -- list/eval/uplevel, Lambda, Introspection"
sections {
    {title "Kernidee" type table mono 0 content {
        {{Code = String}     {Tcl-Skripte sind nur Strings -- konstruierbar zur Laufzeit}}
        {{eval}              {fuehrt String als Skript aus}}
        {{apply}             {fuehrt Lambda aus (8.5+)}}
        {{Introspektion}     {info, namespace, package erlauben Selbstinspektion}}
        {{Pruefung}          {info commands, info procs, info args, info body}}
    }}
    {title "Script vs. Command-Prefix" type table mono 0 content {
        {{Script}            {String mit Tcl-Befehlen -- "puts hi; set x 1"}}
        {{Command-Prefix}    {Liste -- erstes Element = Befehl, Rest = Args}}
        {{Beispiel Script}   {after 1000 {puts hi}  -- Script}}
        {{Beispiel Prefix}   {after 1000 [list puts hi]  -- Prefix-Liste}}
        {{Sicherer}          {IMMER list verwenden bei Variablen-Interpolation}}
    }}
    {title "list vs. eval" type code content {
        {# UNSICHER -- Whitespace + Sonderzeichen zerlegen den String}
        {set name "Mein Wert"}
        {after 1000 "process $name"   ;# zerfaellt in 3 Args}
        {# SICHER -- list quotet automatisch}
        {after 1000 [list process $name]  ;# bleibt 1 Arg}
        {# eval mit list ist OK:}
        {eval [list cmd $arg1 $arg2]   ;# = cmd $arg1 $arg2 (sicher)}
        {eval cmd $arg1 $arg2          ;# UNSICHER bei Whitespace}
    }}
    {title "uplevel -- in Aufrufer-Scope" type code content {
        {# Skript IM AUFRUFER-Frame ausfuehren}
        "proc setLocal {name val} {"
        {    uplevel 1 [list set $name $val]}
        "}"
        "proc test {} {"
        {    setLocal x 42}
        {    puts $x       ;# 42, im test-Frame gesetzt}
        "}"
        {# uplevel #0 = global Scope; uplevel 2 = 2 Frames hoch}
    }}
    {title "upvar -- Variable durchreichen" type code content {
        {# Variable des Aufrufers im aktuellen Frame binden}
        "proc swap {avar bvar} {"
        {    upvar 1 $avar a $bvar b   ;# level NUR einmal, danach Paare}
        {    set tmp $a; set a $b; set b $tmp}
        "}"
        {set x 1; set y 2}
        {swap x y}
        {puts "$x $y"   ;# 2 1}
    }}
    {title "Lambda + apply (Tcl 8.5+)" type code content {
        {# Lambda = Liste {ARGS BODY ?NAMESPACE?}}
        {set add {{a b} {expr {$a + $b}}}}
        {puts [apply $add 3 4]   ;# 7}
        {# Inline}
        {puts [apply {{x} {expr {$x * $x}}} 5]   ;# 25}
        {# Lambda im Namespace}
        {set fn [list {x} {expr {$x + $::offset}} ::myNS]}
        {apply $fn 10}
    }}
    {title "Introspection" type table mono 1 content {
        {{info commands}     {alle Befehle (Built-in + Procs)}}
        {{info procs}        {nur User-Procs}}
        {{info args $proc}   {Parameter-Liste}}
        {{info body $proc}   {Quellcode}}
        {{info default $proc $a v} {Default-Wert}}
        {{info exists $var}  {Variable existiert?}}
        {{info level}        {Aktuelle Stack-Tiefe}}
        {{info level 0}      {Aufruf des aktuellen Procs (Cmd + Args)}}
        {{info coroutine}    {Name der laufenden Coroutine}}
        {{info script}       {Datei-Pfad des aktuellen Scripts}}
    }}
    {title "Code-Generierung" type code content {
        {# Proc dynamisch erzeugen}
        "proc makeAdder {n} {"
        {    set body "expr {\$x + $n}"   ;# \$ -> Literal $; { } sind nicht special in "..."}
        {    proc adder${n} {x} $body}
        "}"
        {makeAdder 5}
        {puts [adder5 10]   ;# 15}
        {# Klassen via Namespace + Ensemble}
        {namespace eval Counter { variable n 0 }}
        {namespace eval Counter { namespace export incr get; namespace ensemble create }}
        {proc Counter::incr {} { variable n; ::incr n }}
        {proc Counter::get {} { variable n; return $n }}
    }}
    {title "Trace fuer Magie" type code content {
        {# Auto-Logging fuer ALLE Variable-Schreibops}
        {trace add variable myvar write [list logSet myvar]}
        {# Lazy Evaluation}
        {trace add variable result read [list compute result]}
        {# Verhindert Schreibzugriff (Callback bekommt 3 Args: name1 name2 op)}
        {proc denyWrite {args} { error "readonly" }}
        {trace add variable readonly write denyWrite}
    }}
    {title "rename + Decorator" type code content {
        {# Original umbenennen, neuen Wrapper drunter}
        {rename puts ::origPuts}
        "proc puts {args} {"
        "    if {[lindex $args 0] eq \"-nonewline\"} {"
        {        ::origPuts {*}$args}
        "    } else {"
        {        ::origPuts "[clock format [clock seconds]]: [lindex $args end]"}
        "    }"
        "}"
        {# Achtung -- bricht alle Skripte die puts so erwarten wie es ist}
    }}
    {title "Stolperfallen" type hint content {
        {eval mit String und Variable-Interpolation = Klassiker fuer Code-Injection. IMMER list nutzen.}
        {uplevel ohne expliziten Frame-Level -- Default ist 1, aber explizit 1 / 2 / #0 ist klarer.}
        {info body und proc-Quoting: Backslash-Hell. Nutze [list ...] und {*} statt String-Konkatenation.}
        {rename auf Built-ins ist gefaehrlich -- bricht Tk, tcltest, viele Pakete (alle erwarten Originale).}
        {Lambda in Liste verstauen aktuell ohne Namespace -- Tcl 9 hat strengere Auswertung.}
    }}
}
