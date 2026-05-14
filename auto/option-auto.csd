# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "option -- Cheat Sheet"
subtitle "Add/retrieve window options to/from the option database"
sections {
    {title "Synopsis" type code content {
        {option add pattern value ?priority?
option clear
option get window name class
option readfile fileName ?priority?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{widgetDefault} {widgetDefault}}
        {{startupFile} {startupFile}}
        {{userDefault} {userDefault}}
        {{interactive} {interactive}}
    }}
    {title "See also" type list content {
        {options(n)}
        {wish(1)}
    }}
    {title "Example" type code content {
        {option add *Button.foreground red startupFile}
        {}
        {entry .e
bind .e <Return> [option get .e returnCommand Command]
option add *.e.returnCommand bell widgetDefault}
    }}
}
