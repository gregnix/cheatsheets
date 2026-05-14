# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "fcopy -- Cheat Sheet"
subtitle "Copy data from one channel to another"
sections {
    {title "Synopsis" type code content {
        {fcopy inputChan outputChan ?-size size? ?-command callback?}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (4x in dieser Page)}
        {.lit -- Mandatory Literal-Argument (bold) (2x in dieser Page)}
        {.optarg -- Optional Argument (2x in dieser Page)}
    }}
    {title "See also" type list content {
        {eof(n)}
        {fblocked(n)}
        {fconfigure(n)}
        {file(n)}
    }}
    {title "Example" type code content {
        {fconfigure $in -translation binary
fconfigure $out -translation binary
fcopy $in $out}
        {}
        {proc Cleanup {in out bytes {error {}}} {
    global total
    set total $bytes
    close $in
    close $out
    if {[string length $error] != 0} {
        # error occurred during the copy
    }
}
set in [open $file1]
set out [socket $server $port]
fcopy $in $out -command [list Cleanup $in $out]
vwait total}
        {}
        {proc CopyMore {in out chunk bytes {error {}}} {
    global total done
    incr total $bytes
    if {([string length $error] != 0) || [eof $in]} {
        set done $total
        close $in
        close $out
    } else {
        fcopy $in $out -size $chunk 
                -command [list CopyMore $in $out $chunk]
    }
}
set in [open $file1]
set out [socket $server $port]
set chunk 1024
set total 0
fcopy $in $out -size $chunk 
        -command [list CopyMore $in $out $chunk]
vwait done}
        {}
        {set flows 2
proc Done {dir args} {
     global flows done
     puts "$dir is over."
     incr flows -1
     if {$flows<=0} {set done 1}
}
fcopy $sok1 $sok2 -command [list Done UP]
fcopy $sok2 $sok1 -command [list Done DOWN]
vwait done}
    }}
}
