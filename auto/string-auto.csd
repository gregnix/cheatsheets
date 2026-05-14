# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "string -- Cheat Sheet"
subtitle "Manipulate strings"
sections {
    {title "Synopsis" type code content {
        {string option arg ?arg? ...}
    }}
    {title "Subcommands (1/2)" type table mono 1 content {
        {{alnum} {alnum}}
        {{alpha} {alpha}}
        {{ascii} {ascii}}
        {{boolean} {boolean}}
        {{control} {control}}
        {{dict} {dict}}
        {{digit} {digit}}
        {{double} {double}}
        {{false} {false}}
        {{graph} {graph}}
        {{integer} {integer}}
        {{list} {list}}
        {{lower} {lower}}
        {{print} {print}}
        {{punct} {punct}}
        {{space} {space}}
        {{true} {true}}
        {{upper} {upper}}
        {{wideinteger} {wideinteger}}
        {{wordchar} {wordchar}}
        {{xdigit} {xdigit}}
        {{x} {x}}
        {{cat} {string cat ?string1? ?string2...?}}
        {{compare} {string compare ?-nocase? ?-length length? string1 string2}}
        {{equal} {string equal ?-nocase? ?-length length? string1 string2}}
    }}
    {title "Subcommands (2/2)" type table mono 1 content {
        {{first} {string first needleString haystackString ?startIndex?}}
        {{index} {string index string charIndex}}
        {{insert} {string insert string index insertString}}
        {{is} {string is class ?-strict? ?-failindex varname? string}}
        {{last} {string last needleString haystackString ?lastIndex?}}
        {{length} {string length string}}
        {{map} {string map ?-nocase? mapping string}}
        {{match} {string match ?-nocase? pattern string}}
        {{range} {string range string first last}}
        {{repeat} {string repeat string count}}
        {{replace} {string replace string first last ?newstring?}}
        {{reverse} {string reverse string}}
        {{tolower} {string tolower string ?first? ?last?}}
        {{totitle} {string totitle string ?first? ?last?}}
        {{toupper} {string toupper string ?first? ?last?}}
        {{trim} {string trim string ?chars?}}
        {{trimleft} {string trimleft string ?chars?}}
        {{trimright} {string trimright string ?chars?}}
        {{wordend} {string wordend string charIndex}}
        {{wordstart} {string wordstart string charIndex}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (47x in dieser Page)}
        {.optarg -- Optional Argument (19x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {expr(n)}
        {list(n)}
    }}
}
