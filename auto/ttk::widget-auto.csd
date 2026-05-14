# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "ttk::widget -- Cheat Sheet"
subtitle "Standard options and commands supported by Tk themed widgets"
sections {
    {title "Synopsis" type code content {
    }}
    {title "Subcommands" type table mono 1 content {
        {{cget} {pathName cget option}}
        {{configure} {pathName configure ?option? ?value option value ...?}}
        {{identify} {pathName identify element x y}}
        {{instate} {pathName instate statespec ?script?}}
        {{xview} {pathName xview}}
        {{xview} {pathName xview index}}
        {{xview} {pathName xview moveto fraction}}
        {{xview} {pathName xview scroll number what}}
        {{yview} {pathName yview}}
        {{yview} {pathName yview index}}
        {{yview} {pathName yview moveto fraction}}
        {{yview} {pathName yview scroll number what}}
        {{state} {pathName state ?stateSpec?}}
        {{style} {pathName style}}
        {{xview} {pathName xview args}}
        {{yview} {pathName yview args}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (23x in dieser Page)}
        {.optarg -- Optional Argument (3x in dieser Page)}
    }}
    {title "See also" type list content {
        {ttk::intro(n)}
        {ttk::style(n)}
    }}
    {title "Example" type code content {
        {set b [ttk::button .b]
# Disable the widget:
$b state disabled
# Invoke the widget only if it is currently pressed and enabled:
$b instate {pressed !disabled} { .b invoke }
# Reenable widget:
$b state !disabled}
    }}
}
