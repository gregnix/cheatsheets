# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "clipboard -- Cheat Sheet"
subtitle "Manipulate Tk clipboard"
sections {
    {title "Synopsis" type code content {
        {clipboard option ?arg? ...}
    }}
    {title "Subcommands" type table mono 1 content {
        {{append} {clipboard append ?-displayof window? ?-format format? ?-type type? ?-\|-? data}}
        {{clear} {clipboard clear ?-displayof window?}}
        {{get} {clipboard get ?-displayof window? ?-type type?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (14x in dieser Page)}
        {.optarg -- Optional Argument (1x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {interp(n)}
        {selection(n)}
    }}
    {title "Example" type code content {
        {if {[catch {clipboard get} contents]} {
    # There were no clipboard contents at all
}}
        {}
        {clipboard clear
clipboard append "some fixed string"}
        {}
        {# This is a very simple canvas serializer;
# it produces a script that recreates the item(s) when executed
proc getItemConfig {canvas tag} {
   set script {}
   foreach item [$canvas find withtag $tag] {
      append script {$canvas create } [$canvas type $item]
      append script { } [$canvas coords $item] { }
      foreach config [$canvas itemconf $item] {
         lassign $config name - - - value
         append script [list $name $value] { }
      }
      append script n
   }
   return [string trim $script]
}
# Set up a binding on a canvas to cut and paste an item
set c [canvas .c]
pack $c
$c create text 150 30 -text "cut and paste me"
bind $c <<Cut>> {
   clipboard clear
   clipboard append -type TkCanvasItem 
         [getItemConfig %W current]
   # Delete because this is cut, not copy.
   %W delete current
}
bind $c <<Paste>> {
   catch {
      set canvas %W
      eval [clipboard get -type TkCanvasItem]
   }
}}
    }}
}
