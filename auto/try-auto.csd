# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "try -- Cheat Sheet"
subtitle "Trap and process errors and exceptions"
sections {
    {title "Synopsis" type code content {
        {try body ?handler? ... ?finally script?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{on} {on code variableList script}}
        {{trap} {trap pattern variableList script}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (8x in dieser Page)}
        {.lit -- Mandatory Literal-Argument (bold) (1x in dieser Page)}
        {.optarg -- Optional Argument (1x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {catch(n)}
        {error(n)}
        {return(n)}
        {throw(n)}
    }}
    {title "Example" type code content {
        {set f [open /some/file/name a]
try {
    puts $f "some message"
    # ...
} finally {
    close $f
}}
        {}
        {try {
    set f [open /some/file/name r]
} trap {POSIX EISDIR} {} {
    puts "failed to open /some/file/name: it's a directory"
} trap {POSIX ENOENT} {} {
    puts "failed to open /some/file/name: it doesn't exist"
}}
        {}
        {proc readfile {filename} {
    set f [open $filename r]
    try {
        fconfigure $f -encoding utf-8 -profile strict
        return [read $f]
    } finally {
        close $f
    }
}}
    }}
}
