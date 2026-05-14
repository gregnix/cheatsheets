title    "tcltest 2.2 -- Cheat Sheet"
subtitle "test, constraint, configure, all.tcl"
sections {
    {title "basic test" type code content {
        {package require tcltest 2.2}
        {namespace import ::tcltest::*}
        {test mytest-1.1 {add} -body { expr {1+1} } -result 2}
        {test mytest-1.2 {upper} -body { string toupper "hi" } -result "HI"}
        {cleanupTests}
    }}
    {title "test options" type table mono 0 content {
        {{-body}             {-body {code to execute}}}
        {{-result}           {-result expectedValue}}
        {{-match}            {-match exact|glob|regexp}}
        {{-returnCodes}      {-returnCodes {ok error}}}
        {{-errorCode}        {-errorCode {POSIX ENOENT *}}}
        {{-setup}            {-setup {code before body}}}
        {{-cleanup}          {-cleanup {code after body}}}
        {{-constraints}      {-constraints {unix hasDisplay}}}
        {{-output}           {-output "expected stdout"}}
    }}
    {title "constraints" type table mono 1 content {
        {{define}            {testConstraint myConst 1}}
        {{condition}         {testConstraint hasTk [info exists tk_version]}}
        {{use}               {test t-1 {} -constraints hasTk -body {}}}
        {{notRoot}           {testConstraint notRoot [expr {$::tcl_platform(user) ne "root"}]}}
        {{knownBug}          {testConstraint knownBug 0}}
        {{skip}              {-constraints {knownBug}}  0}
        {{built-in}          {unix win mac unixOrWin knownBug}  0}
    }}
    {title "configure" type table mono 1 content {
        {{verbose}           {configure -verbose {body error}}}
        {{match}             {configure -match {mytest-1.*}}}
        {{skip}              {configure -skip {slow-*}}}
        {{tmpdir}            {configure -tmpdir /tmp/tcltest}}
    }}
    {title "all.tcl pattern" type code content {
        {package require tcltest 2.2}
        {namespace import ::tcltest::*}
        {configure -testdir [file dirname [file normalize [info script]]]}
        {configure -file *.test   ;# -file = Datei-Glob (Default); -pattern = Test-Namen-Glob}
        {runAllTests}
    }}
    {title "assert helpers" type table mono 1 content {
        {{exact}             {test t {} -body {expr} -result val}}
        {{glob match}        {test t {} -match glob -result {fo*}}}
        {{error}             {-returnCodes error -result "msg"}}
        {{error code}        {-returnCodes error -errorCode {TCL *}}}
        {{stdout}            {-output "expected\n"}}
    }}
    {title "mytest proc pattern" type code content {
        {proc mytest {name desc args} { ... }}
        {    set pattern [dict get $args -result]}
        {    regsub -all { [*] } $pattern {*} pattern}
        {    test $name $desc {*}$args -match glob -result $pattern}
    }}
    {title "tips" type table mono 0 content {
        {{no puts}           {puts in source -> tcltest counts as error}}
        {{destroy}           {always destroy after finish -- avoid truncation}}
        {{constraint}        {testConstraint before test that uses it}}
        {{tmpdir}            {use tcltest::temporaryDirectory for temp files}  1}
        {{cleanup}           {file delete in -cleanup}}
        {{version}           {package versions pdf4tcl  ;# check loaded}  1}
    }}
}
