title    "Tcl regexp / regsub -- Cheat Sheet"
subtitle "Regular Expressions: Match, Capture, Ersetzung (ARE-Default)"
sections {
    {title "Tcls Default: ARE" type hint content {
        {Tcl nutzt standardmaessig ARE (Advanced Regular Expressions) -- maechtiger als POSIX BRE/ERE.}
        {Hauptunterschied: in Tcl-ARE matcht  .  ALLE Zeichen INKLUSIVE Newline!}
        {Mit  (?n)  wechselt Tcl in Newline-sensitive Mode -- dann matcht . keinen Newline.}
        {Mit  -line  bei regexp wird (?n) automatisch aktiviert.}
    }}
    {title "regexp -- Syntax" type table mono 1 content {
        {{Form}              {regexp ?opts? RE STRING ?MATCHVAR? ?SUBVAR ...?}  1}
        {{Rueckgabe}         {1 wenn Match, 0 wenn nicht; mit -all: Anzahl}}
        {{MATCHVAR}          {gesamter Match}}
        {{SUBVAR}            {Capture-Gruppen ($0, $1, ...)}}
    }}
    {title "regexp -- Optionen" type table mono 0 content {
        {{-all}              {alle Vorkommen, nicht nur erstes}}
        {{-nocase}           {Gross-/Kleinschreibung ignorieren}}
        {{-line}             {Newline-sensitive: Anker pro Zeile, . matcht keinen Newline}}
        {{-linestop}         {nur: . matcht keinen Newline}}
        {{-lineanchor}       {nur: Anker pro Zeile}}
        {{-start N}          {ab Offset N suchen}}
        {{-indices}          {Positionen statt Strings zurueck}}
        {{-inline}           {Match-Liste statt VAR-Befuellung}}
        {{-expanded}         {Whitespace und Kommentare im RE}}
        {{--}                {Ende der Optionen}}
    }}
    {title "Embedded Optionen im RE" type table mono 1 content {
        {{paren-i}           {(?i) -- nocase ab hier}}
        {{paren-n}           {(?n) -- newline-sensitive}}
        {{paren-s}           {(?s) -- single-line (default in ARE)}}
        {{paren-x}           {(?x) -- expanded: Whitespace ignorieren}}
        {{paren-q}           {(?q) -- literaler Match}}
    }}
    {title "Pattern-Syntax (Klassen)" type table mono 1 content {
        {{Punkt}             {. -- beliebiges Zeichen inkl. Newline (ARE-Default!)}}
        {{[abc]}             {a, b, oder c}}
        {{[^abc]}            {nicht a, b, c}}
        {{[a-z]}             {Bereich a..z}}
        {{Digit}             {\d -- 0-9}}
        {{Word}              {\w -- a-zA-Z0-9_}}
        {{Whitespace}        {\s -- inkl. Newline}}
        {{[[:alpha:]]}       {POSIX-Klasse}}
    }}
    {title "Quantoren + Anker" type table mono 1 content {
        {{Stern}             {* -- 0 oder mehr (greedy)}}
        {{Plus}              {+ -- 1 oder mehr}}
        {{Frage}             {? -- 0 oder 1}}
        {{n bis m}           {{n,m} -- Wiederholung}}
        {{Lazy}              {*? -- non-greedy}}
        {{Anker-Start}       {^ -- String-Anfang (oder Zeile bei -line/(?n))}}
        {{Anker-Ende}        {$ -- String-Ende (oder Zeile bei -line/(?n))}}
        {{Wort-Grenzen}      {\m \M \y -- start, end, beide}}
    }}
    {title "Capture-Gruppen" type code content {
        {regexp {(\d+)-(\d+)} "Foo 123-456 Bar" all a b}
        {puts "$all $a $b"   ;# -> "123-456 123 456"}
        {# Nicht-capturing: (?:...)}
        {regexp {(?:abc)+ (\d+)} "abcabc 42" m num}
        {# Inline -- Match-Liste}
        {set parts [regexp -inline {(\w+)=(\w+)} "name=Alice"]}
    }}
    {title "regsub -- Syntax" type table mono 1 content {
        {{Form}              {regsub ?opts? RE STRING SUBSPEC ?VARNAME?}  1}
        {{ohne VAR}          {gibt Ergebnis zurueck}}
        {{mit VAR}           {speichert in VAR, gibt Anzahl Ersetzungen zurueck}}
    }}
    {title "regsub -- SUBSPEC" type table mono 1 content {
        {{Match}             {& oder \0 -- gesamter Match}}
        {{Gruppen}           {\1 \2 \3 -- Capture-Gruppen}}
        {{literal-amp}       {\& -- literales &}}
        {{Beispiel}          {regsub -all {(\w+) (\w+)} "Hello World" {\2 \1} -> "World Hello"}  1}
    }}
    {title "Beispiele" type code content {
        {# Alle Ziffernfolgen extrahieren}
        {regexp -all -inline {\d+} "a1b22c333"   ;# -> 1 22 333}
        {# Mehrzeiliger Match (per option)}
        {regexp -line {^Title: (.+)$} $text -> title}
        {# Punkt matcht Newline -- default in ARE!}
        {regexp {a.b} "a\nb"     ;# matched 1 (default)}
        {regexp {(?n)a.b} "a\nb" ;# matched 0 (newline-sensitive)}
        {# Substitution mit Backref}
        {regsub -all {\s+} $line " " line       ;# normalize whitespace}
        {regsub -all -nocase {color} $text colour text}
    }}
    {title "Stolperfallen" type hint content {
        {. matcht in Tcl-ARE ALLE Zeichen inkl. Newline (Default) -- mit (?n) oder -line aktivierst du Newline-sensitive.}
        {RE in {} statt "" -- so wird Tcl NICHT vor Tcl-Backslash-Sub aufgeloest, sauber bei \d \s usw.}
        {Greedy default: a.*b matcht maximal -- bei Bedarf .*? oder konkrete Klassen.}
        {-line ist Kombination von -linestop und -lineanchor; falls nur eines noetig, gezielt waehlen.}
        {regsub gibt Anzahl als Wert zurueck WENN VARNAME gesetzt -- sonst den Ergebnis-String.}
    }}
}
