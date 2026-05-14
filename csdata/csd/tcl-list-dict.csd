title    "Tcl List & Dict -- Cheat Sheet"
subtitle "list, lsearch, lsort, lmap, dict"
sections {
    {title "list build" type table mono 1 content {
        {{list}              {list a b c  ;# safe quoting}}
        {{lappend}           {lappend var a b c}}
        {{linsert}           {linsert $l 2 "x"}}
        {{lreplace}          {lreplace $l 1 2 "new"}}
        {{concat}            {concat $l1 $l2}}
        {{lrepeat}           {lrepeat 3 0  -> {0 0 0}}}
    }}
    {title "list access" type table mono 1 content {
        {{lindex}            {lindex $l 0}}
        {{lindex nest}       {lindex $l 0 1  ;# nested}}
        {{llength}           {llength $l}}
        {{lrange}            {lrange $l 1 end}}
        {{lassign}           {lassign $l a b c}}
        {{lreverse}          {lreverse $l}}
        {{lset}              {lset l 2 "new"}}
    }}
    {title "list search" type table mono 1 content {
        {{lsearch}           {lsearch $l "foo"}}
        {{-exact}            {lsearch -exact $l $val}}
        {{-glob}             {lsearch -glob $l "fo*"}}
        {{-regexp}           {lsearch -regexp $l {^\d+}}}
        {{-nocase}           {lsearch -nocase $l "Foo"}}
        {{-all}              {lsearch -all $l $val}}
        {{-inline}           {lsearch -inline -all $l "fo*"}}
        {{lcontain}          {expr {$val in $l}}}
    }}
    {title "list sort" type table mono 1 content {
        {{lsort}             {lsort $l  ;# alpha ascending}}
        {{-integer}          {lsort -integer $l}}
        {{-real}             {lsort -real $l}}
        {{-decr}             {lsort -decreasing $l}}
        {{-nocase}           {lsort -nocase $l}}
        {{-unique}           {lsort -unique $l}}
        {{-index}            {lsort -index 1 $l}}
        {{-command}          {lsort -command myCompare $l}}
    }}
    {title "list functional" type table mono 1 content {
        {{foreach}           {foreach item $l { ... }}}
        {{lmap}              {lmap x $l {expr {$x * 2}}}}
        {{lmap pair}         {lmap {k v} $pairs {list $v $k}}}
        {{lfilter}           {lmap x $l {if {$x>0} {set x} continue}}}
        {{apply}             {apply {x {expr {$x+1}}} 5}}
    }}
    {title "dict build" type table mono 1 content {
        {{create}            {dict create k1 v1 k2 v2}}
        {{dict set}          {dict set d key value}}
        {{unset}             {dict unset d key}}
        {{merge}             {dict merge $d1 $d2}}
        {{update}            {dict update d k v { set v new }}}
        {{append}            {dict append d key " more"}}
        {{incr}              {dict incr d counter}}
    }}
    {title "dict access" type table mono 1 content {
        {{get}               {dict get $d key}}
        {{get nested}        {dict get $d a b c}}
        {{exists}            {dict exists $d key}}
        {{keys}              {dict keys $d ?pattern?}}
        {{values}            {dict values $d}}
        {{size}              {dict size $d}}
        {{dict for}          {dict for {k v} $d { ... }}}
        {{filter}            {dict filter $d value "fo*"}}
    }}
    {title "dict patterns" type table mono 1 content {
        {{default}           {set v [dict get $d k]  ;# error if missing}}
        {{safe get}          {if {[dict exists $d k]} {dict get $d k}}}
        {{with}              {dict with d { puts $key }}}
        {{nested set}        {dict set d a b c "val"}}
        {{auto incr}         {dict incr d hits  ;# creates if missing}}
    }}
}
