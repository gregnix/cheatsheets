# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "ttk::style -- Cheat Sheet"
subtitle "Manipulate style database"
sections {
    {title "Synopsis" type code content {
        {ttk::style option ?args?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{element} {ttk::style element create elementName type ?args...?}}
        {{element} {ttk::style element names}}
        {{element} {ttk::style element options element}}
        {{theme} {ttk::style theme create themeName ?-parent basedon? ?-settings script... ?}}
        {{theme} {ttk::style theme names}}
        {{theme} {ttk::style theme settings themeName script}}
        {{theme} {ttk::style theme styles ?themeName?}}
        {{theme} {ttk::style theme use ?themeName?}}
        {{configure} {ttk::style configure style ?-option ?value option value...? ?}}
        {{element} {ttk::style element}}
        {{layout} {ttk::style layout style ?layoutSpec?}}
        {{lookup} {ttk::style lookup style -option ?state ?default??}}
        {{map} {ttk::style map style ?-option { statespec value... }?}}
        {{theme} {ttk::style theme}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (36x in dieser Page)}
        {.optarg -- Optional Argument (6x in dieser Page)}
    }}
    {title "See also" type list content {
        {ttk::intro(n)}
        {ttk::widget(n)}
        {photo(n)}
        {ttk_image(n)}
    }}
}
