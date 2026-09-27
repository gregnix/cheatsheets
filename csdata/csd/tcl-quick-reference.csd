title    "Tcl Quick Reference (8.6 / 9.0) -- Cheat Sheet"
subtitle "Modernisierte Tranter-Karte (1994 -> 2026). Wallchart-Stil: alles auf einen Blick."
sections {
    {title "Basic Language Features" type table mono 1 content {
        {{; / newline}       {Statement-Trenner}}
        {{#}                 {Kommentar (NUR an Command-Position!)}}
        {{var}               {einfache Variable -- existiert nach 'set'}}
        {{var(idx)}          {assoziative Array-Variable (Key = beliebiger String)}}
        {{var(i,j)}          {mehrdim. Array (Key "i,j" -- KEIN echtes 2D)}}
        {{$var}              {Variable-Substitution}}
        {{${var}xyz}         {Variable-Substitution mit Trenner}}
        {{[cmd]}             {Command-Substitution: set x [expr 1+2]}}
        {{\char}             {Backslash-Substitution (siehe unten)}}
        {{"..."}              {Quoting MIT Substitution ($, [], \)}}
        {{braces}            {Quoting OHNE Substitution (deferred)}}
        {{lassign}           {parallel: lassign $list a b c   ;# 8.5+}}
        {{eq ne in ni}       {String/List-Operatoren in expr (8.4 / 8.5+)}}
    }}
    {title "Backslash Substitutions" type table mono 1 content {
        {{\a \b \f}          {Bell, Backspace, FormFeed}}
        {{\n \r \t \v}       {LF, CR, TAB, VTAB}}
        {{\\ \" \{ \}}       {Literal-Backslash und reservierte Zeichen}}
        {{\space}            {Space (escape am Zeilenende)}}
        {{\newline}          {Zeilen-Fortsetzung -> ein Leerzeichen}}
        {{\ddd}              {Oktal (1-3 Ziffern, 0-7)}}
        {{\xhh}              {Hex (1-2 Ziffern in 8.6; GENAU 2 in Tcl 9!)}}
        {{\uXXXX}            {Unicode BMP (4 Hex-Ziffern)}}
        {{\UXXXXXXXX}        {Unicode voll inkl. Supplementary (8 Hex, 8.6+)}}
    }}
    {title "Built-In Variables" type table mono 1 content {
        {{argc argv argv0}   {Anzahl, Liste, Skriptname der CLI-Args}}
        {{env(NAME)}         {Umgebungsvariablen (Array)}}
        {{auto_path}         {Suchpfad fuer 'package require' und auto-load}}
        {{errorCode}         {Liste mit Fehler-Kategorie nach Fehler}}
        {{errorInfo}         {Stacktrace nach Fehler}}
        {{tcl_platform}      {Array: platform os osVersion machine wordSize ...}}
        {{tcl_version}       {"8.6" oder "9.0" (Major.Minor)}}
        {{tcl_patchLevel}    {"8.6.14" / "9.0.0" voller Versionsstring}}
        {{tcl_library}       {Pfad zur tcl-Init-Library}}
        {{tcl_pkgPath}       {systemweite Paket-Pfade}}
        {{tcl_interactive}   {1 wenn Tcl interaktiv (Shell)}}
        {{tcl_precision}     {Float-Praezision -- in 9.0.4 weiter setzbar}}
        {{tcl_prompt1/2}     {Prompt-String und Continuation-Prompt}}
    }}
    {title "Operatoren (abnehmend)" type table mono 1 content {
        {{- ~ !}             {unaer minus, bitNOT, logNOT}}
        {{**}                {Potenz (8.5+, rechts-assoziativ)}}
        {{* / %}             {mul, div, modulo}}
        {{+ -}               {add, sub}}
        {{<< >>}             {Shift links / arithm. rechts}}
        {{< > <= >=}         {numerische/lex. Vergleiche}}
        {{== !=}             {gleich / ungleich (numerisch wenn moeglich)}}
        {{eq ne}             {String-Vergleich (8.4+)}}
        {{in ni}             {List-Mitglied / nicht (8.5+)}}
        {{&}                 {bitAND}}
        {{^}                 {bitXOR}}
        {{|}                 {bitOR}}
        {{&&}                {logAND}}
        {{||}                {logOR}}
        {{?:}                {Ternaer: x ? y : z}}
    }}
    {title "Math Functions" type table mono 0 content {
        {{Allgemein}         {abs bool double int isqrt max min round wide}}
        {{Floor/Ceil/Mod}    {ceil floor fmod pow (oder Operator **)}}
        {{Wurzel/Log/Exp}    {sqrt isqrt exp log log10 hypot}}
        {{Trigonometrie}     {sin cos tan asin acos atan atan2 sinh cosh tanh}}
        {{Zufall}            {rand (0.0..1.0), srand (Seed)}}
        {{Tcl 9}             {arbitrary precision integers -- KEIN Overflow}}
    }}
    {title "String-Befehle" type table mono 1 content {
        {{string length}     {Zeichen: Tcl 9 = Codepoints; 8.6 = Tcl_UniChar 16 Bit (Non-BMP = 2)}}
        {{string index}      {string index $s 0 / end / end-2}}
        {{string range}      {string range $s 0 4}}
        {{string compare}    {-nocase -length N -> -1 / 0 / 1}}
        {{string equal}      {-nocase -length N -> 0 / 1; eq-Op besser}}
        {{string match}      {string match "*.tcl" $f   ;# glob-Pattern}}
        {{string tolower}    {auch toupper, totitle (Locale-naiv)}}
        {{string trim}       {auch trimleft/trimright $s ?chars?}}
        {{string first/last} {Substring-Suche, -1 bei Fehlschlag}}
        {{string replace}    {string replace $s 0 4 "neu"}}
        {{string cat}        {Konkatenieren (8.6.2+) -- robust}}
        {{string is}         {-strict CLASS $s: integer double alpha list ...}}
        {{string map}        {string map {a A b B} $s   ;# Mehrfach-Ersetzung}}
        {{format / scan}     {printf-/scanf-aehnlich (siehe format-scan.csd)}}
        {{subst}             {subst -nocommands $template}}
    }}
    {title "List-Befehle" type table mono 1 content {
        {{list}              {list a b c   ;# sauberes Quoting}}
        {{llength}           {Laenge der Liste}}
        {{lindex}            {lindex $L 0 / end / end-1; nested: $L 1 2}}
        {{lrange}            {lrange $L 0 4   (end, end-N OK)}}
        {{lappend}           {lappend var v ...   ;# in-place, effizient}}
        {{linsert}           {linsert $L 2 a b   ;# gibt neue Liste}}
        {{lreplace}          {lreplace $L 1 3 ?neu?   ;# aendern/loeschen}}
        {{lrepeat}           {lrepeat 5 0   (8.5+)}}
        {{lreverse}          {lreverse $L   (8.5+)}}
        {{lsort}             {-integer -real -dict -nocase -unique -command -index}}
        {{lsearch}           {-glob (Default) -exact -regexp -inline -all -not}}
        {{lassign}           {parallel (8.5+); Rest -> letzte Variable}}
        {{lmap}              {lmap x $L { expr {$x*2} }   ;# map (8.6+)}}
        {{join / split}      {join $L sep ; split $s ?chars?}}
        {{concat}            {concat $L1 $L2   ;# achtet auf Quoting}}
    }}
    {title "dict-Befehle (8.5+)" type table mono 1 content {
        {{dict create}       {dict create k1 v1 k2 v2 ...}}
        {{dict get}          {dict get $D k ?k...?   ;# nested}}
        {{dict set}          {dict set var k ?k...? v   ;# in-place, nested}}
        {{dict unset}        {dict unset var k}}
        {{dict exists}       {dict exists $D k -> 0/1}}
        {{dict keys}         {dict keys $D ; auch dict values $D}}
        {{dict size}         {Anzahl Paare}}
        {{dict for}          {dict for {k v} $D { ... }}}
        {{dict map}          {dict map {k v} $D { ... }   ;# (8.6+)}}
        {{dict merge}        {dict merge $D1 $D2   ;# D2 gewinnt}}
        {{dict update}       {temp. lokale Var, autom. write-back}}
        {{dict with}         {Keys als Vars; AUTOMATISCH write-back am Ende!}}
        {{dict incr}         {dict incr var k ?n?   ;# Counter}}
        {{dict append}       {dict append var k str}}
    }}
    {title "Control Flow" type code content {
        {if {$x > 0} {puts pos} elseif {$x < 0} {puts neg} else {puts null}}
        {while {$i < 10} { incr i }}
        {for {set i 0} {$i < 10} {incr i} { puts $i }}
        {foreach x $list { puts $x }}
        {foreach {a b} {1 2 3 4} { puts "$a:$b" }   ;# parallele Variablen}
        {foreach a $L1 b $L2 { ... }   ;# parallel ueber zwei Listen}
        {switch -exact $val { foo {body1} bar {body2} default {body3} }}
        {switch -regexp $val { {^[0-9]+$} {body} }}
        {break / continue   ;# Schleifen-Kontrolle}
        {try { risky } on error {msg opts} { puts "Fehler: $msg" } finally { cleanup }}
        {throw {ERR CODE} "message"   ;# 8.6+; bevorzugt vor 'error' wo passend}
        {catch {risky} resultVar optsVar   ;# Klassiker, immer noch OK}
    }}
    {title "Prozeduren / apply" type table mono 1 content {
        {{proc}              {proc name {arg ?{arg dflt}? args} body}}
        {{return}            {?-code C? ?-level N? ?-errorinfo I? ?val?}}
        {{global}            {globale Var(s) im proc-Body sichtbar machen}}
        {{variable}          {NS-Variable (auch in proc fuer Sichtbarkeit)}}
        {{upvar}             {upvar ?lvl? other my   ;# Var-Linking zum Aufrufer}}
        {{uplevel}           {uplevel ?lvl? script   ;# im Aufrufer-Frame}}
        {{apply}             {apply {{a b} body} 1 2   ;# Lambda (8.5+)}}
        {{tailcall}          {tailcall cmd args   ;# echter Tail-Call (8.6+)}}
        {{coroutine}         {coroutine NAME body  + yield/yieldto (8.6+)}}
    }}
    {title "I/O Channels" type table mono 1 content {
        {{puts}              {?-nonewline? ?ch? S   (default stdout)}}
        {{gets}              {gets ch ?var?  ;# ohne var: Inhalt; mit: Laenge/-1=EOF}}
        {{read}              {read ch ?n?   ;# n Bytes oder bis EOF}}
        {{open}              {open name ?mode? ?perm?   (r w r+ w+ a a+)}}
        {{close}             {close ch ?dir?   ;# dir=read|write fuer Half-close}}
        {{flush / seek}      {seek ch off ?start|current|end?}}
        {{tell / eof}        {Position; 1 = EOF}}
        {{fconfigure}        {-encoding -translation -buffering -blocking ...}}
        {{fileevent}         {fileevent ch readable|writable script}}
        {{chan}              {moderner Wrapper: chan read/close/pipe/postevent ...}}
        {{after}             {after ms ?script?   ;# Timer / Sleep}}
    }}
    {title "Filesystem" type table mono 1 content {
        {{file exists}       {existiert ueberhaupt}}
        {{file isfile/isdir} {Typ-Test (isdirectory)}}
        {{file readable}     {auch -writable -executable}}
        {{file size}         {auch mtime, atime}}
        {{file join}         {file join $a $b   ;# plattformneutral}}
        {{file dirname}      {auch tail, extension, rootname}}
        {{file normalize}    {absoluter, kanonischer Pfad}}
        {{file copy}         {?-force? src dst; auch rename / delete}}
        {{file mkdir}        {Verzeichnis(se) anlegen}}
        {{file attributes}   {Permissions, Owner usw.}}
        {{glob}              {?-nocomplain? ?-types? ?-directory D? PAT}}
        {{pwd / cd}          {aktuelles Verzeichnis}}
    }}
    {title "Regex (ARE, ab 8.1)" type table mono 1 content {
        {{regexp}            {?switches? RE STR ?varN ...?}}
        {{regsub}            {?-all -nocase? RE STR REPL ?var?}}
        {{Switches}          {-all -inline -indices -nocase -line -expanded -start}}
        {{.}                 {beliebiges Zeichen INKL. Newline im ARE-Default}}
        {{^ $}               {Anker; mit -line: Zeilen-Anker}}
        {{\m \M \y \Y}       {Wort-Anfang/Ende; Word-Boundary (= \b)}}
        {{\d \w \s}          {Ziffer/Wort/Whitespace (+ \D \W \S Negationen)}}
        {{[abc] [^abc]}      {Zeichen-Klassen; [a-z] Range}}
        {{[[:alpha:]]}       {POSIX: alpha digit alnum upper lower space ...}}
        {{X* X+ X? X{n,m}}   {Quantifizierer gierig; ? nach quant = non-greedy}}
        {{(...)}             {Capture; (?:...) ohne; \1 \2 Backref}}
        {{(?i:...)}          {Inline-Flags: i nocase, x expanded, s . matcht \n}}
        {{\1..\9 \&}         {regsub-Replacement: Backrefs, gesamter Match}}
    }}
    {title "Filename Globbing" type table mono 1 content {
        {{?}                 {EIN Zeichen}}
        {{*}                 {0+ Zeichen (KEIN Slash; nicht rekursiv)}}
        {{**}                {NICHT rekursiv (Mythos!) -- nur 2x *}}
        {{[abc] [a-z]}       {Zeichen-Klassen}}
        {{ {a,b,c} }         {Alternativen}}
        {{~  ~user}          {Home in 8.6; in Tcl 9 ENTFERNT -> file home / file tildeexpand}}
        {{-directory D}      {nur in D suchen; Pfade ohne Praefix}}
        {{-types}            {d=dir f=file x=exec r=read w=write ...}}
        {{-nocomplain}       {leere Liste statt Fehler}}
        {{-tails}            {nur Dateinamen statt voller Pfade}}
        {{1 Pattern!}        {glob {*.c *.h} ist EIN Pattern, nicht zwei}}
    }}
    {title "exec / open '|' " type table mono 1 content {
        {{exec}              {exec cmd args  ;# sync; Result=stdout; rc!=0 -> Fehler}}
        {{|}                 {Pipe (stdout -> stdin)}}
        {{|&}                {Pipe (stdout UND stderr)}}
        {{< file}            {stdin aus Datei}}
        {{<@ chan}           {stdin aus Channel}}
        {{<< value}          {stdin = Literal-String}}
        {{>  2>  >&}         {stdout / stderr / beide in Datei (Overwrite)}}
        {{>> 2>> >>&}        {Append-Varianten}}
        {{>@ 2>@ >&@}        {an Channel}}
        {{&}                 {Background -> Liste mit PIDs zurueck}}
        {{-ignorestderr}     {stderr nicht als Fehler werten (8.5+)}}
        {{--}                {Ende der exec-Optionen markieren}}
        {{open "|cmd" r/w}   {asynchrone Pipe als Channel}}
    }}
    {title "info ?subcmd?" type table mono 1 content {
        {{info commands}     {?pat? -- existierende Befehle}}
        {{info procs}        {?pat? -- nur Procs}}
        {{info exists}       {info exists var -> 0/1 im aktuellen Scope}}
        {{info vars}         {auch globals, locals ?pat?}}
        {{info args}         {auch body, default $procName ...}}
        {{info level}        {Stack-Tiefe; N (abs.) / -N (rel.)}}
        {{info frame}        {?N? -- file/line/proc (8.5+)}}
        {{info tclversion}   {auch info patchlevel}}
        {{info script}       {laufendes Script ("" wenn interaktiv)}}
        {{info nameof...}    {info nameofexecutable -> tclsh-Pfad}}
        {{info hostname}     {auch info library}}
        {{info object}       {TclOO-Reflection (siehe tcloo.csd)}}
        {{info class}        {TclOO-Klassen-Reflection}}
    }}
    {title "Namespaces" type code content {
        {namespace eval ::myapp { variable counter 0 ; proc inc {} {variable counter; incr counter} }}
        {namespace export inc}
        {namespace import ::myapp::*}
        {namespace current   ;# aktueller NS (in proc-Body)}
        {namespace which NAME   ;# Voll-qualifizierter Name oder ""}
        {namespace delete ::myapp}
        {namespace path {::tcl::mathfunc ::myapp}   ;# Suchpfad}
        {# WICHTIG: 'variable' in proc-Body fuer NS-Variable; KEIN automatisches Sehen}
    }}
    {title "TclOO (8.6+)" type code content {
        {oo::class create Animal { variable name ; constructor {n} {set name $n} ; method bark {} {puts "$name: woof"} }}
        {oo::class create Dog { superclass Animal ; method bark {} { next ; puts "  ...mit Schwanzwedeln" } }}
        {set d [Dog new "Rex"] ; $d bark}
        {oo::define Dog method run {} { puts "Rex rennt" }}
        {info object class $d ; info object isa typeof $d Animal   ;# NICHT 'isa class'!}
    }}
    {title "Tcl 9 -- Was anders ist" type table mono 0 content {
        {{Encoding}          {UTF-8 intern; -profile strict/replace/tcl8}}
        {{Big Integers}      {arbitrary precision automatisch (kein Overflow)}}
        {{Strings}           {echte Codepoints; string length zaehlt SMP in 9 als 1, in 8.6 als 2}}
        {{~}                 {automatische Tilde-Expansion ENTFERNT -> file home / file tildeexpand}}
        {{tcl_precision}     {in 9.0.4 weiter setzbar (nicht read-only)}}
        {{tcl_platform}      {neu: pointerSize, byteOrder klarer}}
        {{Channels}          {chan-Kommandos bevorzugt; close ?dir? = Half-close}}
        {{Migration}         {Cheatsheet: tcl-migration-86-90.csd}}
    }}
    {title "trace + after + clock" type table mono 1 content {
        {{trace var}         {trace add variable V OPS CMD}}
        {{trace exec}        {trace add execution C OPS CMD  (enter leave step)}}
        {{trace OPS}         {variable: read write unset array}}
        {{trace remove/info} {symmetrisch zu add}}
        {{after ms}          {N ms blockierend (kein Eventloop!)}}
        {{after ms script}   {async Timer; ID -> 'after cancel ID'}}
        {{after idle}        {beim naechsten Eventloop-Idle}}
        {{clock seconds}     {jetzt als Unix-Epoch}}
        {{clock format}      {-format "%Y-%m-%d" -locale de -timezone :UTC}}
        {{clock scan}        {clock scan "2026-01-15" -format "%Y-%m-%d"}}
        {{clock add}         {clock add $t 1 day  ;# rechnen mit Zeiten}}
    }}
    {title "Stolperfallen" type hint content {
        {Kommentar # NUR an Command-Position -- "set x 1  # nope" ist KEIN Kommentar, sondern Syntax-Error.}
        {Braces {...} = KEINE Substitution. "$..." = MIT Substitution. Liste-Literale IMMER in {...}.}
        {string length $s -- Tcl 9 Codepoints, 8.6 Tcl_UniChar 16 Bit (Non-BMP = 2). Bytes: string length [encoding convertto utf-8 $s].}
        {expr {$x == "yes"} -- nutzt nicht den eq-Operator; bei String-Vergleichen IMMER eq/ne.}
        {if {$x} {body} -- expr im if quoted in {}; sonst wird $x DOPPELT substituiert (Sicherheit + Performance!).}
        {lsearch ohne -exact ist -glob -- "*" und "?" sind Wildcards!}
        {dict with var ... -- schreibt am Ende ALLE lokalen Vars zurueck ins dict. Auch versehentliche!}
        {Tcl 9: Tcl_UniChar 32 Bit. Vorher SMP-Zeichen zwei 16-Bit-Einheiten (Surrogate).}
    }}
}
