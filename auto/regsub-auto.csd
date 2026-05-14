# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "regsub -- Cheat Sheet"
subtitle "Perform substitutions based on regular expression pattern matching"
sections {
    {title "Synopsis" type code content {
        {regsub ?switches? exp string subSpec ?varName?}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (3x in dieser Page)}
        {.optarg -- Optional Argument (2x in dieser Page)}
    }}
    {title "See also" type list content {
        {regexp(n)}
        {re_syntax(n)}
        {subst(n)}
        {string(n)}
    }}
    {title "Example" type code content {
        {regsub -all {mfooM} $string bar string}
        {}
        {regsub -all {(?b)<foo>} $string bar string}
        {}
        {regsub -nocase {yinterestingy} $string {"&"} string}
        {}
        {# This RE is just a character class for almost everything "bad"
set RE {[][{};#$ rtu0080-uffff]}
# We will substitute with a fragment of Tcl script in brackets
set substitution {[format u%04x [scan "&" %c]]}
# Now we apply the substitution to get a subst-string that
# will perform the computational parts of the conversion. Note
# that newline is handled specially through string map since
# backslash-newline is a special sequence.
set quoted [subst [string map {n {u000a}} 
        [regsub -all $RE $string $substitution]]]}
        {}
        {# This RE is just a character class for everything "bad"
set RE {[][{};#$su0080-uffff]}
# This encodes what the RE described above matches
proc encodeChar {ch} {
    # newline is handled specially since backslash-newline is a
    # special sequence.
    if {$ch eq "n"} {
        return "u000a"
    }
    # No point in writing this as a one-liner
    scan $ch %c charNumber
    format "u%04x" $charNumber
}
set quoted [regsub -all -command $RE $string encodeChar]}
        {}
        {# Match one of the sequences in a URL-encoded string that needs
# fixing, converting + to space and %XX to the right character
# (e.g., %7e becomes ~)
set RE {(+)|%([0-9A-Fa-f]{2})}
# Note that -command uses a command prefix, not a command name
set decoded [regsub -all -command $RE $string {apply {{- p h} {
    # + is a special case; handle directly
    if {$p eq "+"} {
        return " "
    }
    # convert hex to a char
    scan $h %x charNumber
    format %c $charNumber
}}}]}
        {}
        {set message "the quIck broWn fOX JUmped oVer the laZy dogS..."
puts [regsub -all -command {w+} $message {string totitle}]
# → The Quick Brown Fox Jumped Over The Lazy Dogs..}
    }}
}
