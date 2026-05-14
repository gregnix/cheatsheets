# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "dict -- Cheat Sheet"
subtitle "Manipulate dictionaries"
sections {
    {title "Synopsis" type code content {
        {dict option arg ?arg? ...}
    }}
    {title "Subcommands" type table mono 1 content {
        {{filter} {dict filter dictionaryValue key ?globPattern ...?}}
        {{filter} {dict filter dictionaryValue script {keyVariable valueVariable} script}}
        {{filter} {dict filter dictionaryValue value ?globPattern ...?}}
        {{append} {dict append dictionaryVariable key ?string ...?}}
        {{create} {dict create ?key value ...?}}
        {{exists} {dict exists dictionaryValue key ?key ...?}}
        {{filter} {dict filter dictionaryValue filterType arg ?arg ...?}}
        {{for} {dict for {keyVariable valueVariable} dictionaryValue body}}
        {{get} {dict get dictionaryValue ?key ...?}}
        {{getdef} {dict getdef}}
        {{getwithdefault} {dict getwithdefault dictionaryValue ?key ...? key default}}
        {{incr} {dict incr dictionaryVariable key ?increment?}}
        {{info} {dict info dictionaryValue}}
        {{keys} {dict keys dictionaryValue ?globPattern?}}
        {{lappend} {dict lappend dictionaryVariable key ?value ...?}}
        {{map} {dict map {keyVariable valueVariable} dictionaryValue body}}
        {{merge} {dict merge ?dictionaryValue ...?}}
        {{remove} {dict remove dictionaryValue ?key ...?}}
        {{replace} {dict replace dictionaryValue ?key value ...?}}
        {{set} {dict set dictionaryVariable key ?key ...? value}}
        {{size} {dict size dictionaryValue}}
        {{unset} {dict unset dictionaryVariable key ?key ...?}}
        {{update} {dict update dictionaryVariable key varName ?key varName ...? body}}
        {{values} {dict values dictionaryValue ?globPattern?}}
        {{with} {dict with dictionaryVariable ?key ...? body}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (86x in dieser Page)}
        {.optarg -- Optional Argument (3x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {append(n)}
        {array(n)}
        {foreach(n)}
        {incr(n)}
        {list(n)}
        {lappend(n)}
        {lmap(n)}
        {set(n)}
    }}
    {title "Example" type code content {
        {# Make a dictionary to map extensions to descriptions
set filetypes [dict create .txt "Text File" .tcl "Tcl File"]
# Add/update the dictionary
dict set filetypes .tcl "Tcl Script"
dict set filetypes .tm  "Tcl Module"
dict set filetypes .gif "GIF Image"
dict set filetypes .png "PNG Image"
# Simple read from the dictionary
set ext ".tcl"
set desc [dict get $filetypes $ext]
puts "$ext is for a $desc"
# Somewhat more complex, with existence test
foreach filename [glob *] {
    set ext [file extension $filename]
    if {[dict exists $filetypes $ext]} {
        puts "$filename is a [dict get $filetypes $ext]"
    }
}}
        {}
        {# Data for one employee
dict set employeeInfo 12345-A forenames "Joe"
dict set employeeInfo 12345-A surname   "Schmoe"
dict set employeeInfo 12345-A street "147 Short Street"
dict set employeeInfo 12345-A city   "Springfield"
dict set employeeInfo 12345-A phone  "555-1234"
# Data for another employee
dict set employeeInfo 98372-J forenames "Anne"
dict set employeeInfo 98372-J surname   "Other"
dict set employeeInfo 98372-J street "32995 Oakdale Way"
dict set employeeInfo 98372-J city   "Springfield"
dict set employeeInfo 98372-J phone  "555-8765"
# The above data probably ought to come from a database...
# Print out some employee info
set i 0
puts "There are [dict size $employeeInfo] employees"
dict for {id info} $employeeInfo {
    puts "Employee #[incr i]: $id"
    dict with info {
        puts "   Name: $forenames $surname"
        puts "   Address: $street, $city"
        puts "   Telephone: $phone"
    }
}
# Another way to iterate and pick out names...
foreach id [dict keys $employeeInfo] {
    puts "Hello, [dict get $employeeInfo $id forenames]!"
}}
        {}
        {# Set up the basic C locale
set capital [dict create C [dict create]]
foreach c [split {abcdefghijklmnopqrstuvwxyz} ""] {
    dict set capital C $c [string toupper $c]
}
# English locales can luckily share the "C" locale
dict set capital en [dict get $capital C]
dict set capital en_US [dict get $capital C]
dict set capital en_GB [dict get $capital C]
# ... and so on for other supported languages ...
# Now get the mapping for the current locale and use it.
set upperCaseMap [dict get $capital $env(LANG)]
set upperCase [string map $upperCaseMap $string]}
        {}
        {proc sumDictionary {varName} {
    upvar 1 $varName vbl
    foreach key [dict keys $vbl] {
        # Manufacture an entry in the subdictionary
        dict set vbl $key total 0
        # Add the values and remove the old
        dict with vbl $key {
            set total [expr {$x + $y + $z}]
            unset x y z
        }
    }
    puts "last total was $total, for key $key"
}
set myDict {
    a {x 1 y 2 z 3}
    b {x 6 y 5 z 4}
}
sumDictionary myDict
#    prints: last total was 15, for key b
puts "dictionary is now \"$myDict\""
#    prints: dictionary is now "a {total 6} b {total 15}"}
        {}
        {set foo {foo {a b} bar 2 baz 3}
dict with foo {}
puts $foo
#    prints: a b foo {a b} bar 2 baz 3}
    }}
}
