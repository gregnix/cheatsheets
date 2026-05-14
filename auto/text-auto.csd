# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "text -- Cheat Sheet"
subtitle "Create and manipulate 'text' hypertext editing widgets"
sections {
    {title "Synopsis" type code content {
        {text pathName ?options?
tk_textCopy pathName
tk_textCut pathName
tk_textPaste pathName}
    }}
    {title "Subcommands (1/3)" type table mono 1 content {
        {{edit} {pathName edit canredo}}
        {{edit} {pathName edit canundo}}
        {{edit} {pathName edit modified ?boolean?}}
        {{edit} {pathName edit redo}}
        {{edit} {pathName edit reset}}
        {{edit} {pathName edit separator}}
        {{edit} {pathName edit undo}}
        {{image} {pathName image cget index option}}
        {{image} {pathName image configure index ?option value ...?}}
        {{image} {pathName image create index ?option value ...?}}
        {{image} {pathName image names}}
        {{mark} {pathName mark gravity markName ?direction?}}
        {{mark} {pathName mark names}}
        {{mark} {pathName mark next index}}
        {{mark} {pathName mark previous index}}
        {{mark} {pathName mark set markName index}}
        {{mark} {pathName mark unset markName ?markName markName ...?}}
        {{peer} {pathName peer create newPathName ?options?}}
        {{peer} {pathName peer names}}
        {{scan} {pathName scan mark x y}}
        {{scan} {pathName scan dragto x y}}
        {{sync} {pathName sync}}
        {{sync} {pathName sync -command command}}
        {{tag} {pathName tag add tagName index1 ?index2 index1 index2 ...?}}
        {{tag} {pathName tag bind tagName ?sequence? ?script?}}
    }}
    {title "Subcommands (2/3)" type table mono 1 content {
        {{tag} {pathName tag cget tagName option}}
        {{tag} {pathName tag configure tagName ?option? ?value? ?option value ...?}}
        {{tag} {pathName tag delete tagName ?tagName ...?}}
        {{tag} {pathName tag lower tagName ?belowThis?}}
        {{tag} {pathName tag names ?index?}}
        {{tag} {pathName tag nextrange tagName index1 ?index2?}}
        {{tag} {pathName tag prevrange tagName index1 ?index2?}}
        {{tag} {pathName tag raise tagName ?aboveThis?}}
        {{tag} {pathName tag ranges tagName}}
        {{tag} {pathName tag remove tagName index1 ?index2 index1 index2 ...?}}
        {{window} {pathName window cget index option}}
        {{window} {pathName window configure index ?option value ...?}}
        {{window} {pathName window create index ?option value ...?}}
        {{window} {pathName window names}}
        {{xview} {pathName xview}}
        {{xview} {pathName xview moveto fraction}}
        {{xview} {pathName xview scroll number what}}
        {{yview} {pathName yview}}
        {{yview} {pathName yview moveto fraction}}
        {{yview} {pathName yview scroll number what}}
        {{yview} {pathName yview ?-pickplace? index}}
        {{yview} {pathName yview number}}
        {{bbox} {pathName bbox index}}
        {{cget} {pathName cget option}}
        {{compare} {pathName compare index1 op index2}}
    }}
    {title "Subcommands (3/3)" type table mono 1 content {
        {{configure} {pathName configure ?option? ?value option value ...?}}
        {{count} {pathName count ?options? index1 index2}}
        {{debug} {pathName debug ?boolean?}}
        {{delete} {pathName delete index1 ?index2 ...?}}
        {{dlineinfo} {pathName dlineinfo index}}
        {{dump} {pathName dump ?switches? index1 ?index2?}}
        {{edit} {pathName edit option ?arg ...?}}
        {{get} {pathName get ?-displaychars? ?--? index1 ?index2 ...?}}
        {{image} {pathName image option ?arg ...?}}
        {{index} {pathName index index}}
        {{insert} {pathName insert index chars ?tagList chars tagList ...?}}
        {{mark} {pathName mark option ?arg ...?}}
        {{peer} {pathName peer option args}}
        {{pendingsync} {pathName pendingsync}}
        {{replace} {pathName replace index1 index2 chars ?tagList chars tagList ...?}}
        {{scan} {pathName scan option args}}
        {{search} {pathName search ?switches? pattern index ?stopIndex?}}
        {{see} {pathName see index}}
        {{sync} {pathName sync ?-command command?}}
        {{tag} {pathName tag option ?arg ...?}}
        {{window} {pathName window option ?arg ...?}}
        {{xview} {pathName xview option args}}
        {{yview} {pathName yview ?args?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (173x in dieser Page)}
        {.optarg -- Optional Argument (23x in dieser Page)}
    }}
    {title "See also" type list content {
        {entry(n)}
        {scrollbar(n)}
    }}
}
