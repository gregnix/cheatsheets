# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "file -- Cheat Sheet"
subtitle "Manipulate file names and attributes"
sections {
    {title "Synopsis" type code content {
        {file option name ?arg arg? ...}
    }}
    {title "Subcommands (1/2)" type table mono 1 content {
        {{atime} {file atime name ?time?}}
        {{attributes} {file attributes}}
        {{attributes} {file attributes}}
        {{attributes} {file attributes name ?option value option value...?}}
        {{channels} {file channels ?pattern?}}
        {{copy} {file copy}}
        {{copy} {file copy ?-force? ?-\|-? source ?source ...? targetDir}}
        {{delete} {file delete ?-force? ?-\|-? ?pathname ...?}}
        {{dirname} {file dirname name}}
        {{executable} {file executable name}}
        {{exists} {file exists name}}
        {{extension} {file extension name}}
        {{home} {file home ?username?}}
        {{isdirectory} {file isdirectory name}}
        {{isfile} {file isfile name}}
        {{join} {file join name ?name ...?}}
        {{link} {file link ?-linktype? linkName ?target?}}
        {{lstat} {file lstat name ?varName?}}
        {{mkdir} {file mkdir ?dir ...?}}
        {{mtime} {file mtime name ?time?}}
        {{nativename} {file nativename name}}
        {{normalize} {file normalize name}}
        {{owned} {file owned name}}
        {{pathtype} {file pathtype name}}
        {{readable} {file readable name}}
    }}
    {title "Subcommands (2/2)" type table mono 1 content {
        {{readlink} {file readlink name}}
        {{rename} {file rename}}
        {{rename} {file rename ?-force? ?-\|-? source ?source ...? targetDir}}
        {{rootname} {file rootname name}}
        {{separator} {file separator ?name?}}
        {{size} {file size name}}
        {{split} {file split name}}
        {{stat} {file stat name ?varName?}}
        {{system} {file system name}}
        {{tail} {file tail name}}
        {{tempdir} {file tempdir ?template?}}
        {{tempfile} {file tempfile ?nameVar? ?template?}}
        {{tildeexpand} {file tildeexpand name}}
        {{type} {file type name}}
        {{volumes} {file volumes}}
        {{writable} {file writable name}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (47x in dieser Page)}
        {.optarg -- Optional Argument (18x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {filename(n)}
        {open(n)}
        {close(n)}
        {eof(n)}
        {gets(n)}
        {tell(n)}
        {seek(n)}
        {fblocked(n)}
        {flush(n)}
    }}
    {title "Example" type code content {
        {proc findMatchingCFiles {dir} {
    set files {}
    switch $::tcl_platform(platform) {
        windows {
            set ext .obj
        }
        unix {
           set ext .o
        }
    }
    foreach file [glob -nocomplain -directory $dir *.c] {
        set objectFile [file tail [file rootname $file]]$ext
        if {[file exists $objectFile]} {
            lappend files $file
        }
    }
    return $files
}}
        {}
        {set oldName foobar.txt
set newName foo/bar.txt
# Make sure that where we're going to move to exists...
if {![file isdirectory [file dirname $newName]]} {
    file mkdir [file dirname $newName]
}
file rename $oldName $newName
file link -symbolic $oldName $newName}
        {}
        {exec {*}[auto_execok start] {} [file nativename C:/Users/fred/example.txt]}
    }}
}
