# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "zipfs -- Cheat Sheet"
subtitle "Mount and work with ZIP files within Tcl"
sections {
    {title "Synopsis" type code content {
        {zipfs canonical ?mountpoint? filename
zipfs exists filename
zipfs find directoryName
zipfs info filename
zipfs list ?(-glob|-regexp)? ?pattern?
zipfs lmkimg outfile inlist ?password? ?infile?
zipfs lmkzip outfile inlist ?password?
zipfs mkimg outfile indir ?strip? ?password? ?infile?
zipfs mkkey password
zipfs mkzip outfile indir ?strip? ?password?
zipfs mount ?zipfile? ?mountpoint? ?password?
zipfs mountdata data mountpoint
zipfs root
zipfs unmount mountpoint}
    }}
    {title "Subcommands" type table mono 1 content {
        {{zipfs} {zipfs canonical ?mountpoint? filename}}
        {{zipfs} {zipfs exists filename}}
        {{zipfs} {zipfs find directoryName}}
        {{zipfs} {zipfs info file}}
        {{zipfs} {zipfs list ?(-glob|-regexp)? ?pattern?}}
        {{zipfs} {zipfs mount}}
        {{zipfs} {zipfs mount}}
        {{zipfs} {zipfs mountdata data mountpoint}}
        {{zipfs} {zipfs root}}
        {{zipfs} {zipfs unmount mountpoint}}
        {{zipfs} {zipfs mkzip outfile indir ?strip? ?password?}}
        {{zipfs} {zipfs mkimg outfile indir ?strip? ?password? ?infile?}}
        {{zipfs} {zipfs mkkey password}}
        {{zipfs} {zipfs lmkimg outfile inlist ?password? ?infile?}}
        {{zipfs} {zipfs lmkzip outfile inlist ?password?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (31x in dieser Page)}
        {.optarg -- Optional Argument (11x in dieser Page)}
    }}
    {title "See also" type list content {
        {tclsh(1)}
        {file(n)}
        {zipfs(3)}
        {zlib(n)}
    }}
    {title "Example" type code content {
        {set zip myApp.zip
set base [file join [zipfs root] myApp]
zipfs mount $zip $base
# $base now has the contents of myApp.zip
source [file join $base app.tcl]
# use the contents, load libraries from it, etc...
zipfs unmount $base}
        {}
        {set sourceDirectory [file normalize myApp]
set targetZip myApp.zip
zipfs mkzip $targetZip $sourceDirectory $sourceDirectory}
        {}
        {set zip myApp.zip
set sourceDir [file normalize myApp]
set password "hunter2"
set base [file join [zipfs root] myApp]
# Create with password
zipfs mkzip $targetZip $sourceDir $sourceDir $password
# Mount with password
zipfs mount $zip $base $password}
        {}
        {set appDir [file normalize myApp]
set img "myApp.bin"
set password "hunter2"
# Create some simple content to define a basic application
file mkdir $appDir
set f [open $appDir/main.tcl w]
puts $f {
    puts "Hi. This is [info script]"
}
close $f
# Create the executable application
zipfs mkimg $img $appDir $appDir $password
# remove the now obsolete temporary appDir folder
file delete -force $appDir
# Launch the executable, printing its output to stdout
exec $img >@stdout
# prints the following line assuming [zipfs root] returns "//zipfs:/":
# Hi. This is //zipfs:/app/main.tcl}
    }}
}
