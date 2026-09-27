title    "Tcl apply & Lambda -- Cheat Sheet"
subtitle "apply, anonyme Funktionen, Closures, funktionale Muster"
sections {
    {title "apply Grundform" type table mono 1 content {
        {{Syntax}            {apply {{args} body} ?arg ...?}}
        {{1 Arg}             {apply {{x} {expr {$x * 2}}} 5  -> 10}}
        {{2 Args}            {apply {{x y} {expr {$x + $y}}} 3 4}}
        {{kein Arg}          {apply {{} {puts "hello"}}}}
        {{varargs}           {apply {{args} {llength $args}} a b c}}
        {{Rückgabe}          {apply gibt Rückgabewert des body zurück}  0}
    }}
    {title "Lambda als Variable" type code content {
        {# Lambda in Variable speichern}
        {set double {{x} {expr {$x * 2}}}}
        {apply $double 7       ;# -> 14}
        ""
        {set add {{x y} {expr {$x + $y}}}}
        {apply $add 3 4        ;# -> 7}
        ""
        {# Als Listenwert übergeben}
        {set ops [list $double $add]}
        {apply [lindex $ops 0] 5  ;# -> 10}
    }}
    {title "Namespace-Argument" type table mono 1 content {
        {{Syntax}            {apply {{args} body ns} ?arg ...?}}
        {{Zweck}             {body wird in Namespace ns ausgeführt}  0}
        {{global ns}         {apply {{x} {set ::g $x} ::} 42}}
        {{eigener ns}        {apply {{x} {set y $x} ::myns} 5}}
        {{Standard}          {ohne ns: globaler Namespace ::}  0}
    }}
    {title "lmap mit Lambda" type code content {
        {# Elemente transformieren}
        {set nums {1 2 3 4 5}}
        {lmap x $nums {expr {$x * $x}}  ;# {1 4 9 16 25}}
        ""
        {# apply + lmap}
        {set sq {{x} {expr {$x * $x}}}}
        {lmap x $nums {apply $sq $x}}
        ""
        {# Filtern (Tcl 8.6+)}
        {lmap x $nums {if {$x > 2} {set x} {continue}}}
    }}
    {title "Tcl hat KEINE lexikalischen Closures" type code content {
        {# Wahre Closure (wie JS/Python) gibt es nicht. Workarounds:}
        {# Variante 1: Command-Prefix mit gebundenem Argument (idiomatisch)}
        {proc multBy {factor x} { expr {$x * $factor} }}
        {set triple [list multBy 3]   ;# 3 ist gebunden}
        {{*}$triple 7   ;# -> 21}
        {# Variante 2: Wert ueber args-Liste an apply binden (sicher, auch bei Sonderzeichen)}
        "proc make_adder {n} {"
        {    return [list ::apply [list {x N} {expr {$x + $N}}] $n]}
        "}"
        {set add5 [make_adder 5]}
        {{*}$add5 10   ;# -> 15}
    }}
    {title "Faktor-Pattern" type code content {
        {# Wert ueber args-Liste binden (sicher); apply ns-Argument ist KEIN Closure-Slot}
        "proc make_multiplier {factor} {"
        {    return [list ::apply [list {x F} {expr {$x * $F}}] $factor]}
        "}"
        {set double [make_multiplier 2]}
        {set triple [make_multiplier 3]}
        {{*}$double 7   ;# -> 14}
        {{*}$triple 7   ;# -> 21}
    }}
    {title "apply als Callback" type code content {
        {# Callback übergeben}
        {proc each {items fn} { foreach x $items { apply $fn $x } }}
        ""
        {each {1 2 3} {{x} { puts "item: $x" }}}
        ""
        {# Mit lsort -command -- apply-Prefix PFLICHT, sonst kein gültiger Command}
        {set cmp [list apply {{a b} {string compare $a $b}}]}
        {lsort -command $cmp {banana apple cherry}}
        ""
        {# after / button: oft [list apply ...] damit spät ausgeführt}
        {after 1000 [list apply {{} { puts "ok" }}]}
        ""
        {# Pipe-Muster}
        {proc pipe {val args} { foreach fn $args { set val [apply $fn $val] }; return $val }}
        {pipe 3 {{x} {expr {$x*2}}} {{x} {expr {$x+1}}}}
    }}
    {title "Callback-Signatur (bind, DnD, …)" type table mono 1 content {
        {{falsche Arity}     {bind ruft mit %W etc. auf -- Lambda-Args müssen passen}  0}
        {{bind + %W}         {bind .b <1> [list apply {{w} { puts $w }} %W]}}
        {{stabil}            {immer [list apply …] für Callbacks speichern}}
    }}
    {title "Alternative: Command-Prefix" type table mono 1 content {
        {{Prefix}            {{*}[list procName gebundenArg]  ;# kein apply}}
        {{Beispiel}          {set triple [list multiplyBy 3]; {*}$triple 5}}
        {{Vorteil}           {Bytecode, keine Closure-Liste nötig}  0}
    }}
    {title "Hilfsproc lambda (Idiom)" type code content {
        {# Wie in TTPL / Tcllib: verkürzt anonyme Proc bauen}
        {proc lambda {params body args} { return [list ::apply [list $params $body] {*}$args] }}
        {lsort -command [lambda {a b} { string compare $a $b }] {b a c}}
    }}
    {title "Vergleich proc vs apply" type table mono 0 content {
        {{proc}              {proc name {args} {body}  ;# global}  1}
        {{apply}             {apply {{args} body} ?arg?  ;# anonym}  1}
        {{Sichtbarkeit}      {proc: global; apply ohne ns: ::}}
        {{Rekursion}         {apply: [self] nicht verfügbar -- nutze proc}}
        {{Performance}       {proc etwas schneller bei Wiederholung}}
        {{Tcl-Version}       {apply ab Tcl 8.5}}
    }}
    {title "Häufige Muster" type table mono 1 content {
        {{einmalig}          {apply {{} { ... }}  ;# sofort ausführen}}
        {{transform}         {lmap x $l {apply $fn $x}}}
        {{reduce}            {set acc [apply $fn $acc $x]}}
        {{dispatch}          {dict set handlers key {{a} {body}}}}
        {{call handler}      {apply [dict get $handlers $key] $arg}}
        {{default arg}       {apply {{x {def 0}} {expr {$x+$def}}} 5}}
    }}
    {title "Fallen & Hinweise" type table mono 0 content {
        {{Arity}             {falsche Argzahl -> Fehler wie bei proc}}
        {{kein self}         {kein TclOO-[self]; [info level] geht im body}}
        {{var scope}         {upvar/uplevel relativ zum apply-Aufruf}}
        {{Closures}          {kein Closure-Slot; dritter Listeneintrag = Namespace}}
        {{kein name}         {apply hat keinen Proc-Namen -- info level 0 beginnt mit apply}}
        {{String-Body}       {Wert einbetten mit "expr {\$x * $n}" -- oft kein Bytecode wie bei {}}}
    }}
}
