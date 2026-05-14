title    "Tcl/Tk Migration 8.6 -> 9.0 -- Cheat Sheet"
subtitle "Sprache, C-API, Encoding, neue Befehle, Tk-Erweiterungen"
sections {
    {title "package require Versions-Suffix" type table mono 1 content {
        {{Falsch}            {package require Tk 8.6  ;# Tcl 9 lehnt ab}  1}
        {{Richtig}           {package require Tk 8.6-  ;# 8.6 oder neuer}  1}
        {{Bereich}           {package require Foo 1.2-2.0}  1}
        {{Grund}             {Bindestrich-Suffix erlaubt offene Versionsbereiche}  0}
    }}
    {title "Tcl_Size statt int (TIP 538)" type table mono 1 content {
        {{Was}               {neuer Typ Tcl_Size = ptrdiff_t (groesser als int)}}
        {{Wo}                {Laengen, Indizes, objc, listLength etc.}}
        {{Tcl 8}             {muss als int oder size_t shimmt werden}}
        {{Tcl 9}             {nativer Typ in tcl.h}}
        {{Migration}         {Stub-Header oder #ifndef Tcl_Size shim}}
    }}
    {title "Encoding-Profile (TIP 656)" type table mono 0 content {
        {{strict}             {Default in Tcl 9 -- Fehler bei ungueltigen Bytes}}
        {{replace}            {Ersetzt Bad Bytes durch Replacement Char}}
        {{tcl8}               {8.6-Verhalten -- silently passthrough}}
        {{Aufruf}              {fconfigure $f -profile tcl8}}
        {{global}              {encoding system; encoding convertfrom -profile ...}}
    }}
    {title "Neue Tcl-9-Befehle" type table mono 1 content {
        {{foreachLine}       {foreachLine line $path { ... }   ;# camelCase + Dateiname als Arg}  1}
        {{readFile}          {set s [readFile $path]}  1}
        {{writeFile}         {writeFile $path $data}  1}
        {{ICU-Modul}         {Unicode-Norm, Collation, Locale-aware}  0}
        {{tcl::tm::path}     {add/remove/list -- nicht mehr versteckt}  0}
    }}
    {title "Removed / Renamed APIs" type table mono 0 content {
        {{Tcl_Free}          {ersetzt: Tcl_Alloc/Tcl_Free Pflicht}}
        {{Tcl_NewStringObj}  {Tcl_Size statt int beim length-Param}}
        {{interp recursionlimit} {bleibt -- aber tailcall bevorzugt}}
        {{Trf-Plugins}        {muessen TIP 656-Profile-aware sein}}
    }}
    {title "Tk-Neuerungen 9.0" type table mono 0 content {
        {{tk print}          {neu: Widget direkt drucken (ersetzt postscript+gs)}}
        {{tkImgSVGnano}      {nativer SVG-Loader (vorher: tkpath/Img)}}
        {{tk sysnotify}      {System-Tray-Benachrichtigungen + tk systray}}
        {{Text-Subsystem}    {modular: tkText*.c statt monolithischem tkText.c (HiDPI nativ)}}
    }}
    {title "Beispiel: Encoding-Profil" type code content {
        {# Datei mit moeglicherweise kaputten UTF-8-Bytes lesen}
        {set f [open kaputt.txt r]}
        {fconfigure $f -encoding utf-8 -profile replace}
        {set data [read $f]; close $f}
        {# In Tcl 8: implizites Profil "tcl8" (silent passthrough, kein Replacement!)}
        {# In Tcl 9: ohne -profile = strict = wirft Fehler bei ungueltigen Bytes}
        {# "replace" muss explizit angefordert werden -- weder in 8 noch 9 Default}
    }}
    {title "Beispiel: C-API Tcl_Size shim" type code content {
        {/* Header-Kompatibilitaet fuer C-Erweiterungen */}
        {#include <tcl.h>}
        {#ifndef Tcl_Size}
        {  typedef int Tcl_Size;}
        {#endif}
        {/* Funktion mit Tcl_Size-Parameter */}
        {int MyCmd(ClientData cd, Tcl_Interp *ip, Tcl_Size objc, Tcl_Obj *const objv[]) { ... }}
    }}
    {title "Stub-Versionsstring (Build-Zeit)" type code content {
        {/* tcl-Erweiterung muss richtigen Versionsstring waehlen */}
        {#ifdef TCLSHA_8}
        {    Tcl_InitStubs(interp, "8.4", 0);}
        {#else}
        {    Tcl_InitStubs(interp, "9.0", 0);}
        {#endif}
    }}
    {title "Stolperfallen" type hint content {
        {Versionspruefung: $tcl_version ist string -- numerischen Vergleich mit expr {$tcl_version >= 9.0}.}
        {Encoding strict bricht Code der bisher mit Mojibake gelebt hat -- Profile rueckwaertskompatibel waehlen.}
        {pkgIndex.tcl: Init-Funktionsname per [string totitle $pkg] -- nicht hardcodiert.}
        {Referenzen: TIPs 538/656/700 + Poster tcl_migration_poster_v2.pdf.}
    }}
}
