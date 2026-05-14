title    "Tcl package & .tm Module -- Cheat Sheet"
subtitle "provide/require/ifneeded -- pkgIndex.tcl, .tm Module, Versionen"
sections {
    {title "Drei Saeulen" type table mono 1 content {
        {{provide}           {package provide mylib 1.0  ;# bei Laden setzen}}
        {{require}           {package require mylib 1.0  ;# Laden anstossen}}
        {{ifneeded}          {package ifneeded mylib 1.0 SCRIPT  ;# Lazy-Loader}}
    }}
    {title "package require -- Varianten" type table mono 1 content {
        {{neueste}           {package require mylib}}
        {{>= 1.0}            {package require mylib 1.0}}
        {{exakt}             {package require -exact mylib 1.0}}
        {{Bereich}           {package require mylib 1.0-2.0}  1}
        {{>= 8.6 (Tcl 9 ok)} {package require Tcl 8.6-}  1}
    }}
    {title "Versions-Suffix (Tcl 9)" type table mono 0 content {
        {{1.0}               {Genau 1.0 oder vorwaertskompatibel}}
        {{1.0-}              {1.0 oder hoeher (offen)}}
        {{1.0-2.0}           {Bereich [1.0, 2.0)}}
        {{Tcl 9-Pflicht}     {Tk 8.6 ist UNGUELTIG -- Tk 8.6- nutzen}}
    }}
    {title "pkgIndex.tcl" type code content {
        {# pkgIndex.tcl -- automatisch via tclsh -e "pkg_mkIndex DIR *.tcl"}
        {package ifneeded mylib 1.0 [list source [file join $dir mylib.tcl]]}
        {package ifneeded mylib::sub 1.0 [list source [file join $dir sub.tcl]]}
    }}
    {title "Auto-Path (klassisch)" type code content {
        {# auto_path bestimmt wo Tcl nach pkgIndex.tcl sucht}
        {lappend auto_path /pfad/zu/lib}
        {puts $auto_path}
        {# Tcl scannt NICHT rekursiv -- nur direkt im auto_path-Verzeichnis und ein Level tiefer}
    }}
    {title ".tm Module (Tcl 8.5+)" type code content {
        {# Datei: mypkg-0.1.tm  enthaelt direkt:}
        {package provide mypkg 0.1}
        {namespace eval ::mypkg {}}
        {# Pfad registrieren:}
        {tcl::tm::path add /pfad/zu/modulen}
        {# Aufruf in Anwendung:}
        {package require mypkg 0.1}
    }}
    {title ".tm Datei-Konvention" type table mono 1 content {
        {{einfach}           {mypkg-0.1.tm}}
        {{mit Namespace}     {mypkg/common-0.1.tm  ;# = mypkg::common}}
        {{tief}              {mypkg/impl/win-0.1.tm  ;# = mypkg::impl::win}}
        {{Pruefung}          {tcl::tm::list  -- aktive .tm-Pfade}}
    }}
    {title "Versionsabfrage" type code content {
        {package versions mylib    ;# alle bekannten Versionen}
        {package present mylib     ;# geladene Version oder Fehler}
        {package names             ;# alle verfuegbaren Pakete}
        {package vsatisfies 1.5 1.0-2.0  ;# 1 wenn 1.5 in [1.0, 2.0)}
    }}
    {title "Stolperfallen" type hint content {
        {Tcl 9 lehnt 'package require Tk 8.6' ab -- IMMER mit Bindestrich-Suffix: 'Tk 8.6-' fuer "8.6 oder neuer".}
        {.tm Module brauchen kein pkgIndex.tcl, aber tcl::tm::path muss den Ordner kennen.}
        {pkg_mkIndex generiert pkgIndex.tcl -- nicht in den Ordner mit Tcl-Skripten committen ohne Review.}
        {Versionsnummern: 1.0a1 (alpha) < 1.0b1 (beta) < 1.0 -- Lexicographic NICHT, sondern Tcl-spezifisch.}
    }}
}
