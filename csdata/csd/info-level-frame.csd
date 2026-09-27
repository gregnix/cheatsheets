title    "Tcl info level & info frame -- Cheat Sheet"
subtitle "Stack-Tiefe, Befehlstext, Frame-Dict — Introspection"
sections {
    {title "info level" type table mono 0 content {
        {{Form}              {info level ?number?}  1}
        {{ohne number}       {Anzahl der aktuellen Aufrufrahmen (Stack-Tiefe)}}
        {{mit number}        {Befehlstext in der angegebenen Ebene}}
    }}
    {title "info level — number" type table mono 0 content {
        {{0}                 {aktueller proc — Befehlstext des laufenden Aufrufs (cmd + Args)}}
        {{1}                 {ABSOLUTE Ebene 1 — aeusserster proc auf dem Stack (NICHT der Aufrufer!)}}
        {{2}                 {ABSOLUTE Ebene 2 — eine Ebene tiefer im Stack}}
        {{-1}                {RELATIV: direkter Aufrufer (eine Ebene zurueck vom aktuellen)}}
        {{-N}                {RELATIV: N Ebenen zurueck — -2 = Aufrufer des Aufrufers}}
    }}
    {title "info frame" type table mono 0 content {
        {{Form}              {info frame ?number?}  1}
        {{ohne Arg}          {Anzahl der aktiven Frames -- NICHT Dict}}
        {{0}                 {aktueller Frame als Dict (anders als info level: 0 = Befehlstext)}}
        {{positiv N}         {ABSOLUT: N=1 ist top-most (global), N waechst Richtung aktuellem}}
        {{negativ -N}        {RELATIV: -1 = Aufrufer, 0 = aktuell (wie info level)}}
        {{Unterschied}       {info level 0 / info frame 0 = aktuell; -1 = Aufrufer. ACHTUNG: ohne Arg ist frame nur die Anzahl}}
    }}
    {title "info frame — typische Schlüssel" type table mono 0 content {
        {{type}              {proc, eval, source, precompiled, …}}
        {{level}             {Rahmen-Index relativ zur Abfrage}}
        {{line}              {Zeilennummer (wenn bekannt)}}
        {{file}              {Dateipfad bei source/eval aus Datei}}
        {{cmd}               {aufgerufener Befehlstext (gekürzt/escaped)}}
        {{proc}              {vollqualifizierter Proc-Name oder leer}}
    }}
    {title "Kurz vs. reichhaltig" type table mono 0 content {
        {{info level}        {schnell: Tiefe oder eine Befehlszeile als String}}
        {{info frame}        {Dict: file, line, type, cmd — Metadaten pro Frame}}
        {{Zusammen}          {Tiefe mit level; Zeile/Datei mit frame}}
    }}
    {title "Beispiele info level" type code content {
        {puts [info level]   ;# Tiefe}
        {puts [info level 0] ;# Name der aktuellen proc}
        {puts [info level 1] ;# ABSOLUTE Ebene 1 (aeusserster proc), NICHT der Aufrufer!}
        {puts [info level -1] ;# Befehlstext des direkten Aufrufers (relativ)}
        {for {set i 0} {$i < [info level]} {incr i} { puts [info level $i] }}
    }}
    {title "Beispiele info frame" type code content {
        {puts [info frame]            ;# Anzahl Frames (KEIN Dict-Aufruf darauf!)}
        {dict get [info frame 0] line  ;# Zeile im AKTUELLEN Frame}
        {dict get [info frame 0] proc  ;# Proc-Name aktuell}
        {dict get [info frame -1] proc ;# Aufrufer}
        {dict get [info frame 1] type  ;# Top-Level Frame (global)}
        {for {set i 1} {$i <= [info frame]} {incr i} { catch {puts [info frame $i]} }}
    }}
    {title "Mit uplevel / upvar" type table mono 0 content {
        {{uplevel 1}         {typisch: Aufrufer = Ebene 1 relativ zum proc}}
        {{upvar 1}           {Variable im Aufrufer — gleiche Ebene wie uplevel 1}}
        {{Tiefe prüfen}      {info level vor riskanten uplevel-Aufrufen}}
    }}
    {title "Grenzfälle" type hint content {
        {Interaktives tclsh / eval ohne Datei: file/line in info frame fehlen oft — dict keys prüfen.}
        {number zu groß: Fehler bei beiden Befehlen — Stack-Walk mit catch absichern.}
    }}
    {title "Hinweise" type list content {
        {Für Datei/Zeile: info frame; für rohen Befehlstext: info level mit number.}
        {Nicht jeder Frame hat alle Schlüssel — Tcl-Version und Bytecode beeinflussen das Dict.}
        {Manpage info(n): Details zu negativen Indizes und globaler Ebene.}
    }}
}
