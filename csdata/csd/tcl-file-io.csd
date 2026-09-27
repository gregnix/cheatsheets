title    "Tcl File & I/O -- Cheat Sheet"
subtitle "open, read, write, file, glob, channels, encoding"
sections {
    {title "open / close" type table mono 1 content {
        {{read}              {set f [open $path r]  ;# read}}
        {{write}             {set f [open $path w]  ;# write}}
        {{append}            {set f [open $path a]  ;# append}}
        {{read+write}        {set f [open $path r+]}}
        {{binary}            {open $path rb  ;# binary read}}
        {{close}             {close $f}}
        {{encoding}          {fconfigure $f -encoding utf-8}}
        {{translation}       {fconfigure $f -translation lf}}
    }}
    {title "read / write" type table mono 1 content {
        {{read all}          {set data [read $f]}}
        {{read n}            {set chunk [read $f 4096]}}
        {{gets}              {gets $f line  ;# one line}}
        {{getlines}          {while {[gets $f l] >= 0} { ... }}}
        {{puts}              {puts $f "text"}}
        {{puts no nl}        {puts -nonewline $f "text"}}
        {{flush}             {flush $f}}
        {{seek}              {seek $f 0  ;# rewind}}
        {{tell}              {tell $f  ;# current position}}
        {{eof}               {eof $f}}
    }}
    {title "file info" type table mono 1 content {
        {{exists}            {file exists $path}}
        {{isfile}            {file isfile $path}}
        {{isdir}             {file isdirectory $path}}
        {{size}              {file size $path}}
        {{mtime}             {file mtime $path}}
        {{readable}          {file readable $path}}
        {{writable}          {file writable $path}}
        {{type}              {file type $path  ;# file/dir/link}}
        {{stat}              {file stat $path arr  ;# full stat}}
    }}
    {title "path manipulation" type table mono 1 content {
        {{join}              {file join dir subdir file.txt}}
        {{dirname}           {file dirname $path}}
        {{tail}              {file tail $path  ;# filename only}}
        {{rootname}          {file rootname file.txt  -> file}}
        {{extension}         {file extension file.txt  -> .txt}}
        {{normalize}         {file normalize $path}}
        {{nativename}        {file nativename $path}}
        {{Tcl 9 Home}        {file home / file tildeexpand  -- ~ in 9 nicht mehr expandiert}  0}
    }}
    {title "file operations" type table mono 1 content {
        {{copy}              {file copy $src $dst}}
        {{rename}            {file rename $src $dst}}
        {{delete}            {file delete $path}}
        {{delete -force}     {file delete -force $dir}}
        {{mkdir}             {file mkdir $dir}}
        {{link}              {file link $link $target}}
        {{glob}              {glob *.tcl}}
        {{glob -dir}         {glob -dir $dir -type f *.tcl}}
        {{glob -nocomplain}  {glob -nocomplain *.pdf}}
    }}
    {title "channels" type table mono 1 content {
        {{stdin}             {gets stdin line}}
        {{stdout}            {puts stdout "text"}}
        {{stderr}            {puts stderr "error"}}
        {{pipe}              {set f [open "| cmd" r]}}
        {{pipe write}        {set f [open "| cmd" w]}}
        {{nonblock}          {fconfigure $f -blocking 0}}
        {{fileevent}         {fileevent $f readable {handler $f}}}
        {{string chan}       {package require tcl::chan::string}}
    }}
    {title "read file patterns" type table mono 1 content {
        {{slurp}             {set f [open $p]; set d [read $f]; close $f; set d}}
        {{lines}             {split [read $f] \n}}
        {{binary read}       {fconfigure $f -translation binary}}
        {{try/finally}       {try { read $f } finally { close $f }}}
    }}
}
