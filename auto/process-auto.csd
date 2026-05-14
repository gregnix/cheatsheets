# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "process -- Cheat Sheet"
subtitle "Subprocess management"
sections {
    {title "Synopsis" type code content {
        {::tcl::process option ?arg arg? ...}
    }}
    {title "Subcommands" type table mono 1 content {
        {{code} {code}}
        {{msg} {msg}}
        {{errorCode} {errorCode}}
        {{autopurge} {::tcl::process autopurge ?flag?}}
        {{list} {::tcl::process list}}
        {{purge} {::tcl::process purge ?pids?}}
        {{status} {::tcl::process status ?switches? ?pids?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (1x in dieser Page)}
        {.optarg -- Optional Argument (4x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {exec(n)}
        {open(n)}
        {pid(n)}
        {Tcl_DetachPids(3)}
        {Tcl_WaitPid(3)}
        {Tcl_ReapDetachedProcs(3)}
    }}
    {title "Example" type code content {
        {::tcl::process autopurge
     → true
::tcl::process autopurge false
     → false
set pid1 [exec command1 a b c | command2 d e f &]
     → 123 456
set chan [open "|command1 a b c | command2 d e f"]
     → file123
set pid2 [pid $chan]
     → 789 1011
::tcl::process list
     → 123 456 789 1011
::tcl::process status
     → 123 0
       456 {1 "child killed: write on pipe with no readers" {
         CHILDKILLED 456 SIGPIPE "write on pipe with no readers"}}
       789 {1 "child suspended: background tty read" {
         CHILDSUSP 789 SIGTTIN "background tty read"}}
       1011 {}
::tcl::process status 123
     → 123 0
::tcl::process status 1011
     → 1011 {}
::tcl::process status -wait
     → 123 0
       456 {1 "child killed: write on pipe with no readers" {
         CHILDKILLED 456 SIGPIPE "write on pipe with no readers"}}
       789 {1 "child suspended: background tty read" {
         CHILDSUSP 789 SIGTTIN "background tty read"}}
       1011 {1 "child process exited abnormally" {
         CHILDSTATUS 1011 -1}}
::tcl::process status 1011
     → 1011 {1 "child process exited abnormally" {
         CHILDSTATUS 1011 -1}}
::tcl::process purge
exec command1 1 2 3 &
     → 1213
::tcl::process list
     → 1213}
    }}
}
