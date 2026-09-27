title    "Tcl String-Modell -- Cheat Sheet"
subtitle "Alles ist ein String -- Dual-Ported Repr, Substitution, EIAS"
sections {
    {title "Das Mantra: EIAS" type table mono 0 content {
        {{Everything Is A String} {Zahlen, Listen, Code, Dicts -- alles String}}
        {{Interpretation}    {haengt vom Kontext ab (welcher Befehl darauf zugreift)}}
        {{Beispiel}          {set x 42  -- $x ist STRING "42", aber expr nutzt es als Zahl}}
        {{Listen}            {set l "1 2 3"  -- nutzbar als Liste UND als String}}
    }}
    {title "Dual-Ported Representation" type table mono 0 content {
        {{Was}               {Tcl-Wert hat String-Form + interne Form (cached)}}
        {{Wann}              {beim ersten Zugriff wird interne Form (z.B. Liste) erzeugt}}
        {{Performance}       {wiederholter Zugriff = O(1) -- kein Re-Parse}}
        {{Shimmer}           {wechselnde Zugriffe (mal Liste, mal Zahl) = staendiges Re-Parse}}
        {{Pruefung}          {tcl::unsupported::representation $var  -- aktuelle Repr}}
    }}
    {title "Substitution-Phasen" type table mono 0 content {
        {{1. Variable}       {$name -> Wert von name}}
        {{2. Command}        {[cmd args] -> Resultat von cmd}}
        {{3. Backslash}      {\n -> Newline; \\ -> Backslash}}
        {{Reihenfolge}       {alle drei in EINEM Pass, links nach rechts}}
        {{In Braces}         {{...} unterdrueckt ALLE drei}}
        {{In Quotes}         {"..." erlaubt alle drei}}
    }}
    {title "Quoting-Regeln" type code content {
        {set x "Hello"}
        {puts "Var: $x"           ;# "Hello" -- substituiert}
        {puts {Var: $x}           ;# {Var: $x} -- literal}
        {puts "Cmd: [string length $x]"   ;# "Cmd: 5"}
        {puts {Cmd: [string length $x]}   ;# Cmd: [string length $x] literal}
        {# Backslash:  \n in "..." wird Newline,  in {...} bleibt literal}
        {puts "A\nB"              ;# A + Newline + B}
        {puts {A\nB}              ;# A\nB literal}
        "puts \"Backslash: \\\\\"     ;# Backslash: \\"
    }}
    {title "Listen-Identitaet" type code content {
        {# Liste IST String und umgekehrt}
        {set l [list a b "c d"]}
        {puts $l                   ;# a b {c d}}
        {puts [llength $l]         ;# 3}
        {# String-Form parsbar als Liste:}
        {set s "1 2 3 4"}
        {foreach x $s { puts $x }  ;# iteriert 1 2 3 4}
        {# Aber NICHT alle Strings sind valide Listen:}
        {set bad "hello \" world"}
        {llength $bad             ;# Fehler -- unmatched quote}
    }}
    {title "Number-Form" type code content {
        {set x "42"}
        {expr {$x + 1}            ;# 43 -- als Int interpretiert}
        {set y "3.14"}
        {expr {$y * 2}            ;# 6.28 -- als Double}
        {# Hex/Oct/Bin-Literale}
        {expr {0xff}              ;# 255}
        {expr {0o17}              ;# 15}
        {expr {0b1010}            ;# 10}
        {# Strikt Int-Vergleich:}
        {set s "42"}
        {if {$s eq "42"} { ... }  ;# WAHR (string)}
        {if {$s == 42}  { ... }   ;# WAHR (numerisch)}
        {# "0042" == 42: 8.6 oktal=34 (falsch); 9.0.4 wahr}
    }}
    {title "Vergleichs-Operatoren" type table mono 0 content {
        {{== / !=}           {NUMERISCH -- konvertiert ggf. zu Zahl}}
        {{eq / ne}           {STRING (Tcl 8.4+)}}
        {{< / > / <= / >=}   {numerisch (oder lex bei Strings)}}
        {{string compare}    {explizit lexikografisch, gibt -1/0/1}}
        {{string equal}      {string equal $a $b -- gibt 0/1 mit -nocase / -length}}
        {{Falle}             {expr {$x == "abc"} ist 0 (String-Vergleich), KEIN Crash -- aber == "042" vs eq "042" verhalten sich anders}}
    }}
    {title "Array vs. List vs. Dict" type table mono 0 content {
        {{Liste}             {String "a b c d"  -- llength, lindex}}
        {{Dict (8.5+)}       {String "k1 v1 k2 v2"  -- dict get / set}}
        {{Array}             {Tcl-Variable mit Index, NICHT String! -- arr(key) = val}}
        {{Wechsel}           {array set arr [list k v]; array get arr -> Liste}}
        {{Empfehlung}        {Dict statt Array fuer Daten -- weil String und uebergebbar}}
    }}
    {title "Internal Repr Beispiel" type code content {
        {# Tcl shimmert zwischen Repraesentationen}
        {set x [list 1 2 3]}
        {tcl::unsupported::representation $x  ;# list-form}
        {expr {$x + 1}    ;# wandelt in Zahl  (Fehler -- Liste!)}
        {# Bei wiederholtem Wechsel: Performance leidet}
        {# Loesung: in Variablen halten OHNE staendigen Format-Wechsel}
    }}
    {title "Stolperfallen" type hint content {
        {eq vs ==: "42" == 42 wahr; "0042" == 42 auf 8.6 falsch (oktal 34), auf 9.0.4 wahr. eq bleibt String.}
        {Listen mit Sonderzeichen: list-Befehl quotet automatisch -- selbst zusammenbauen via concat ist fehleranfaellig.}
        {Shimmering: list -> dict -> int -> list ... -- jeder Wechsel parst neu. Mit catch oder Tracing diagnostizieren.}
        {Variable expansion in {...}: NICHT moeglich. Wenn dynamisch noetig: format / subst / [list ...] verwenden.}
        {expr ohne Braces ist langsam UND unsicher: expr "$x + 1" parst $x als Code. IMMER expr {$x + 1}.}
    }}
}
