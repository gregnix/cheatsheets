# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "ttk::treeview -- Cheat Sheet"
subtitle "hierarchical multicolumn data display widget"
sections {
    {title "Synopsis" type code content {
        {ttk::treeview pathname ?options?}
    }}
    {title "Subcommands (1/3)" type table mono 1 content {
        {{pathname} {pathname cellselection set cellList}}
        {{pathname} {pathname cellselection set firstCell lastCell}}
        {{pathname} {pathname cellselection add cellList}}
        {{pathname} {pathname cellselection add firstCell lastCell}}
        {{pathname} {pathname cellselection remove cellList}}
        {{pathname} {pathname cellselection remove firstCell lastCell}}
        {{pathname} {pathname cellselection toggle cellList}}
        {{pathname} {pathname cellselection toggle firstCell lastCell}}
        {{heading} {heading}}
        {{separator} {separator}}
        {{tree} {tree}}
        {{cell} {cell}}
        {{pathname} {pathname}}
        {{pathname} {pathname identify item x y}}
        {{pathname} {pathname identify column x y}}
        {{pathname} {pathname identify cell x y}}
        {{pathname} {pathname identify element x y}}
        {{pathname} {pathname identify row x y}}
        {{pathname} {pathname selection set itemList}}
        {{pathname} {pathname selection add itemList}}
        {{pathname} {pathname selection remove itemList}}
        {{pathname} {pathname selection toggle itemList}}
        {{tag} {pathName tag cell add tag cellList}}
        {{tag} {pathName tag cell has tagName ?cell?}}
        {{tag} {pathName tag cell remove tag ?cellList?}}
    }}
    {title "Subcommands (2/3)" type table mono 1 content {
        {{tag} {pathName tag add tag items}}
        {{tag} {pathName tag bind tagName ?sequence? ?script?}}
        {{tag} {pathName tag cell subcommand...}}
        {{tag} {pathName tag configure tagName ?option? ?value option value...?}}
        {{tag} {pathName tag delete tagName}}
        {{tag} {pathName tag has tagName ?item?}}
        {{tag} {pathName tag names}}
        {{tag} {pathName tag remove tag ?items?}}
        {{pathname} {pathname bbox item ?column?}}
        {{pathname} {pathname cellselection ?selop arg ...?}}
        {{pathname} {pathname children item ?newchildren?}}
        {{pathname} {pathname column column ?-option ?value -option value...?}}
        {{pathname} {pathname delete itemList}}
        {{pathname} {pathname detach itemList}}
        {{pathname} {pathname detached ?item?}}
        {{pathname} {pathname exists item}}
        {{pathname} {pathname focus ?item?}}
        {{pathname} {pathname heading column ?-option ?value -option value...?}}
        {{pathname} {pathname identify component x y}}
        {{pathname} {pathname index item}}
        {{pathname} {pathname insert parent index ?-id id? options...}}
        {{pathname} {pathname item item ?-option ?value -option value...?}}
        {{pathname} {pathname move item parent index}}
        {{pathname} {pathname next item}}
        {{pathname} {pathname parent item}}
    }}
    {title "Subcommands (3/3)" type table mono 1 content {
        {{pathname} {pathname prev item}}
        {{pathname} {pathname see item}}
        {{pathname} {pathname selection ?selop itemList?}}
        {{pathname} {pathname set item ?column? ?value?}}
        {{tag} {pathName tag args...}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (154x in dieser Page)}
        {.optarg -- Optional Argument (14x in dieser Page)}
    }}
    {title "See also" type list content {
        {ttk::widget(n)}
        {listbox(n)}
        {image(n)}
        {bind(n)}
    }}
}
