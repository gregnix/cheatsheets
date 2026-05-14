title    {Tcl 8.6 — Kurzreferenz}
subtitle {Listen · Dict · String · Steuerung}
sections {
    {title {Listen}  type table  mono 1  content {
        {{Erstes / Rest}   {lassign $lst a b c; lindex $lst end}}
        {{Sublists / Map}  {lrange $lst i j; lmap x $lst { expr {$x*2} }}}
        {{Sort / Suchen}   {lsort -integer $lst; lsearch -inline $lst $pat}}
        {{Dict als Liste}  {dict get $d key; dict with d { set key val }}}
    }}
    {title {Dict}  type table  mono 1  content {
        {{Lesen / Schreiben} {dict get $d k; dict set d k v; dict unset d k}}
        {{Iterieren}       {dict for {k v} $d { … }; dict keys $d; dict values $d}}
        {{Verschachtelt}   {dict get $d k1 k2; dict merge $a $b}}
    }}
    {title {String & Info}  type table  mono 1  content {
        {{Teile}           {string range $s i j; string first $needle $s}}
        {{Vergleich}       {string equal -nocase $a $b; string match *pat* $s}}
        {{Objekt}          {string length $s; append s x; binary scan $b …}}
        {{Namespace}       {namespace eval ns { … }; namespace import ::ns::*}}
    }}
    {title {Steuerung}  type code  content {
        {if {$x} { … } elseif {$y} { … } else { … }}
        {while {$cond} { … }; for {set i 0} {$i<$n} {incr i} { … }}
        {foreach {a b} $pairs { … }; try { … } trap {TYPE} msg { … }}
        {proc p {a {b ""}} { return [expr {$a+$b}] }}
    }}
    {title {Hinweis}  type hint  content {
        {Braces {} verhindern Substitution; in "…" werden $ und [ ausgewertet. list / dict-Einträge mit Leerzeichen immer quoten.}
    }}
}
