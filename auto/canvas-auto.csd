# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "canvas -- Cheat Sheet"
subtitle "Create and manipulate 'canvas' hypergraphics drawing surface widgets"
sections {
    {title "Synopsis" type code content {
        {canvas pathName ?options?}
    }}
    {title "Subcommands (1/3)" type table mono 1 content {
        {{above} {above tagOrId}}
        {{all} {all}}
        {{below} {below tagOrId}}
        {{closest} {closest x y ?halo? ?start?}}
        {{enclosed} {enclosed x1 y1 x2 y2}}
        {{overlapping} {overlapping x1 y1 x2 y2}}
        {{withtag} {withtag tagOrId}}
        {{scan} {pathName scan mark x y}}
        {{scan} {pathName scan dragto x y ?gain?}}
        {{select} {pathName select adjust tagOrId index}}
        {{select} {pathName select clear}}
        {{select} {pathName select from tagOrId index}}
        {{select} {pathName select item}}
        {{select} {pathName select to tagOrId index}}
        {{xview} {pathName xview}}
        {{xview} {pathName xview moveto fraction}}
        {{xview} {pathName xview scroll number what}}
        {{yview} {pathName yview}}
        {{yview} {pathName yview moveto fraction}}
        {{yview} {pathName yview scroll number what}}
        {{addtag} {pathName addtag tag searchSpec ?arg ...?}}
        {{bbox} {pathName bbox tagOrId ?tagOrId tagOrId ...?}}
        {{bind} {pathName bind tagOrId ?sequence? ?command?}}
        {{canvasx} {pathName canvasx screenx ?gridspacing?}}
        {{canvasy} {pathName canvasy screeny ?gridspacing?}}
    }}
    {title "Subcommands (2/3)" type table mono 1 content {
        {{cget} {pathName cget option}}
        {{configure} {pathName configure ?option? ?value? ?option value ...?}}
        {{coords} {pathName coords tagOrId ?coordList?}}
        {{create} {pathName create type coordList ?option value ...?}}
        {{dchars} {pathName dchars tagOrId first ?last?}}
        {{delete} {pathName delete ?tagOrId tagOrId ...?}}
        {{dtag} {pathName dtag tagOrId ?tagToDelete?}}
        {{find} {pathName find searchCommand ?arg ...?}}
        {{focus} {pathName focus ?tagOrId?}}
        {{gettags} {pathName gettags tagOrId}}
        {{icursor} {pathName icursor tagOrId index}}
        {{image} {pathName image imagename ?subsample? ?zoom?}}
        {{imove} {pathName imove tagOrId index x y}}
        {{index} {pathName index tagOrId index}}
        {{insert} {pathName insert tagOrId beforeThis string}}
        {{itemcget} {pathName itemcget tagOrId option}}
        {{itemconfigure} {pathName itemconfigure tagOrId ?option? ?value? ?option value ...?}}
        {{lower} {pathName lower tagOrId ?belowThis?}}
        {{move} {pathName move tagOrId xAmount yAmount}}
        {{moveto} {pathName moveto tagOrId xPos yPos}}
        {{postscript} {pathName postscript ?option value option value ...?}}
        {{raise} {pathName raise tagOrId ?aboveThis?}}
        {{rchars} {pathName rchars tagOrId first last string}}
        {{rotate} {pathName rotate tagOrId xOrigin yOrigin angle}}
        {{scale} {pathName scale tagOrId xOrigin yOrigin xScale yScale}}
    }}
    {title "Subcommands (3/3)" type table mono 1 content {
        {{scan} {pathName scan option args}}
        {{select} {pathName select option ?tagOrId arg?}}
        {{type} {pathName type tagOrId}}
        {{xview} {pathName xview ?args?}}
        {{yview} {pathName yview ?args?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (122x in dieser Page)}
        {.optarg -- Optional Argument (22x in dieser Page)}
    }}
    {title "See also" type list content {
        {bind(n)}
        {font(n)}
        {image(n)}
        {scrollbar(n)}
    }}
}
