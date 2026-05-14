# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "listbox -- Cheat Sheet"
subtitle "Create and manipulate 'listbox' item list widgets"
sections {
    {title "Synopsis" type code content {
        {listbox pathName ?options?}
    }}
    {title "Subcommands (1/2)" type table mono 1 content {
        {{scan} {pathName scan mark x y}}
        {{scan} {pathName scan dragto x y.}}
        {{selection} {pathName selection anchor index}}
        {{selection} {pathName selection clear first ?last?}}
        {{selection} {pathName selection includes index}}
        {{selection} {pathName selection set first ?last?}}
        {{xview} {pathName xview}}
        {{xview} {pathName xview index}}
        {{xview} {pathName xview moveto fraction}}
        {{xview} {pathName xview scroll number what}}
        {{yview} {pathName yview}}
        {{yview} {pathName yview index}}
        {{yview} {pathName yview moveto fraction}}
        {{yview} {pathName yview scroll number what}}
        {{activate} {pathName activate index}}
        {{bbox} {pathName bbox index}}
        {{cget} {pathName cget option}}
        {{configure} {pathName configure ?option? ?value option value ...?}}
        {{curselection} {pathName curselection}}
        {{delete} {pathName delete first ?last?}}
        {{get} {pathName get first ?last?}}
        {{index} {pathName index index}}
        {{insert} {pathName insert index ?element element ...?}}
        {{itemcget} {pathName itemcget index option}}
        {{itemconfigure} {pathName itemconfigure index ?option? ?value? ?option value ...?}}
    }}
    {title "Subcommands (2/2)" type table mono 1 content {
        {{nearest} {pathName nearest y}}
        {{scan} {pathName scan option args}}
        {{see} {pathName see index}}
        {{selection} {pathName selection option arg}}
        {{size} {pathName size}}
        {{xview} {pathName xview ?args}}
        {{yview} {pathName yview ?args?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (54x in dieser Page)}
        {.optarg -- Optional Argument (9x in dieser Page)}
    }}
    {title "See also" type list content {
        {ttk::treeview(n)}
    }}
}
