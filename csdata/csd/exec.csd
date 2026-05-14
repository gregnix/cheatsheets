title    "Tcl exec -- Cheat Sheet"
subtitle "Externe Programme: Aufruf, Pipes, Stdin/Stdout/Stderr, Fehler"
sections {
    {title "Grundlagen" type table mono 1 content {
        {{Aufruf}            {set out [exec ls -l]}  1}
        {{mehrere Args}      {exec grep "pattern" file.txt}  1}
        {{Windows-Built-in}  {exec cmd /c dir}  1}
        {{Hintergrund}       {exec long-job &  ;# gibt PID zurueck}  1}
        {{Datei einlesen}    {exec cat < input.txt}  1}
        {{Datei schreiben}   {exec cmd > output.txt}  1}
    }}
    {title "Stderr-Handling" type table mono 1 content {
        {{Stderr -> Stdout}  {exec cmd 2>@1}  1}
        {{Stderr -> Datei}   {exec cmd 2> stderr.log}  1}
        {{Stderr verwerfen}  {exec cmd 2>/dev/null  ;# Win: 2>NUL}  1}
        {{Stderr in stdout}  {set both [exec cmd 2>@1]  ;# 2>@1 leitet stderr in stdout (Bash-Idiom); 2>@CHAN braucht Filehandle}  1}
    }}
    {title "Pipes" type code content {
        {# Aufruf mit Pipe (in Tcl-Syntax)}
        {set out [exec ls | grep .tcl | wc -l]}
        {# Pipe-Channel oeffnen (asynchron)}
        {set pipe [open "| long-running" r]}
        {fconfigure $pipe -blocking 0}
        {fileevent $pipe readable [list handle $pipe]}
        {# ...; spaeter: close $pipe}
    }}
    {title "Fehlerbehandlung" type code content {
        {# exec wirft Tcl-Fehler bei Exit-Code != 0}
        "if {[catch {exec grep pattern $file} result errInfo]} {"
        {    set code [dict get $errInfo -errorcode]}
        {    # CHILDSTATUS pid exitcode}
        {    puts "grep failed: $result"}
        "} else {"
        {    puts "found: $result"}
        "}"
    }}
    {title "Trennzeichen" type table mono 0 content {
        {{< file}            {Stdin von Datei}}
        {{<<DATA}            {Stdin als Tcl-String  -- exec sed s/x/y/ << "abc"}}
        {{> file}            {Stdout in Datei (truncate)}}
        {{>> file}           {Stdout an Datei anhaengen}}
        {{2> file}           {Stderr in Datei}}
        {{2>@1}              {Stderr -> Stdout zusammenfuehren}}
        {{<@ chan}           {Stdin von Tcl-Channel}}
        {{>@ chan}           {Stdout in Tcl-Channel}}
    }}
    {title "Argument-Quoting" type code content {
        {# Tcl macht KEIN Shell-Quoting -- Args durchgereicht wie sie sind}
        {exec grep "Hello World" $file        ;# 1 Arg "Hello World"}
        {set arg "Hello World"}
        {exec grep $arg $file                 ;# auch 1 Arg}
        {# Listen mit {*} expandieren}
        {set args {-i --color=auto pattern}}
        {exec grep {*}$args $file}
    }}
    {title "Beispiel: Tool-Output parsen" type code content {
        {set lines [split [exec git log --oneline -n 5] \n]}
        "foreach line $lines {"
        {    if {[regexp {^(\w+) (.+)$} $line -> hash msg]} { puts "$hash: $msg" }}
        "}"
    }}
    {title "exec vs. open Pipe" type table mono 0 content {
        {{exec}              {synchron, blockt bis Ende, Output als String}}
        {{open "\| cmd"}     {asynchron, Channel, fuer fileevent / Streaming}}
        {{exec ... &}        {Hintergrund -- gibt PID zurueck, kein Channel}}
        {{Wahl-Hilfe}        {Streaming + UI -> open Pipe; einmaliger Aufruf -> exec}}
    }}
    {title "Stolperfallen" type hint content {
        {Glob/Wildcards: exec macht KEIN Glob -- glob explizit nutzen oder via cmd/sh: exec sh -c "ls *.tcl".}
        {Stderr-Warnungen (z.B. von git, pdftocairo) loesen Fehler aus -- mit 2>@1 oder catch absichern.}
        {Pipe-Channel mit -blocking 0: vor close mit fileevent leeren oder Daten gehen verloren.}
        {Auf Windows ist exec dir kein Programm -- exec cmd /c dir verwenden (cmd ist die Shell).}
        {chan configure $pipe -buffering line -- sonst kommt Output erst beim Close vollstaendig.}
    }}
}
