# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "split -- Cheat Sheet"
subtitle "Split a string into a proper Tcl list"
sections {
    {title "Synopsis" type code content {
        {split string ?splitChars?}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (1x in dieser Page)}
        {.optarg -- Optional Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {join(n)}
        {list(n)}
        {string(n)}
    }}
    {title "Example" type code content {
        {split "comp.lang.tcl" .
      → comp lang tcl}
        {}
        {split "alpha beta gamma" "temp"
      → al {ha b} {} {a ga} {} a}
        {}
        {split "Example with (unbalanced brace character"
      → Example with (unbalanced brace character}
        {}
        {split "Hello world" {}
      → H e l l o { } w o r l d}
        {}
        {## Read the file
set fid [open /etc/passwd]
set content [read $fid]
close $fid
## Split into records on newlines
set records [split $content "n"]
## Iterate over the records
foreach rec $records {
    ## Split into fields on colons
    set fields [split $rec ":"]
    ## Assign fields to variables and print some out...
    lassign $fields 
            userName password uid grp longName homeDir shell
    puts "$longName uses [file tail $shell] for a login shell"
}}
    }}
}
