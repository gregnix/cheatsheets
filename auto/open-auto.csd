# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "open -- Cheat Sheet"
subtitle "Open a file-based or command pipeline channel"
sections {
    {title "Synopsis" type code content {
        {open fileName
open fileName access
open fileName access permissions}
    }}
    {title "Subcommands" type table mono 1 content {
        {{r} {r}}
        {{w} {w}}
        {{a} {a}}
        {{RDONLY} {RDONLY}}
        {{WRONLY} {WRONLY}}
        {{RDWR} {RDWR}}
        {{APPEND} {APPEND}}
        {{BINARY} {BINARY}}
        {{CREAT} {CREAT}}
        {{EXCL} {EXCL}}
        {{NOCTTY} {NOCTTY}}
        {{NONBLOCK} {NONBLOCK}}
        {{TRUNC} {TRUNC}}
    }}
    {title "See also" type list content {
        {file(n)}
        {close(n)}
        {filename(n)}
        {fconfigure(n)}
        {gets(n)}
        {read(n)}
        {puts(n)}
        {exec(n)}
        {pid(n)}
        {fopen(3)}
    }}
    {title "Example" type code content {
        {set myNewFile [open filename.txt {WRONLY CREAT EXCL}]}
        {}
        {set myLogFile [open filename.log "a"]
fconfigure $myLogFile -buffering line}
        {}
        {set fl [open "| ls this_file_does_not_exist"]
set data [read $fl]
if {[catch {close $fl} err]} {
    puts "ls command failed: $err"
}}
        {}
        {set fl [open |[list create_image_data $input] "rb"]
set binData [read $fl]
close $fl}
        {}
        {chan configure stdin -inputmode password
try {
    chan puts -nonewline "Password: "
    chan flush stdout
    set thePassword [chan gets stdin]
} finally {
    chan configure stdin -inputmode reset
}}
    }}
}
