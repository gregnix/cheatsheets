# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "menu -- Cheat Sheet"
subtitle "Create and manipulate 'menu' widgets and menubars"
sections {
    {title "Synopsis" type code content {
        {menu pathName ?options?
tk_menuSetFocus pathName}
    }}
    {title "Subcommands" type table mono 1 content {
        {{active} {active}}
        {{end} {end}}
        {{last} {last}}
        {{number} {number}}
        {{id} {id}}
        {{pattern} {pattern}}
        {{activate} {pathName activate index}}
        {{add} {pathName add type ?id? ?option value option value ...?}}
        {{cget} {pathName cget option}}
        {{clone} {pathName clone newPathname ?cloneType?}}
        {{configure} {pathName configure ?option? ?value option value ...?}}
        {{delete} {pathName delete index1 ?index2?}}
        {{entrycget} {pathName entrycget index option}}
        {{entryconfigure} {pathName entryconfigure index ?options...?}}
        {{id} {pathName id index}}
        {{index} {pathName index index}}
        {{insert} {pathName insert index type ?id? ?option value option value ...?}}
        {{invoke} {pathName invoke index}}
        {{post} {pathName post x y ?index?}}
        {{postcascade} {pathName postcascade index}}
        {{type} {pathName type index}}
        {{unpost} {pathName unpost}}
        {{xposition} {pathName xposition index}}
        {{yposition} {pathName yposition index}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (33x in dieser Page)}
        {.optarg -- Optional Argument (7x in dieser Page)}
    }}
    {title "See also" type list content {
        {bind(n)}
        {menubutton(n)}
        {ttk::menubutton(n)}
        {toplevel(n)}
    }}
}
