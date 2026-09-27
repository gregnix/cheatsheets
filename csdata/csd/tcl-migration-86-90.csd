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
        {{Was}               {Tcl_Size = ptrdiff_t; Breite plattformabhaengig}}
        {{Wo}                {Laengen, Indizes, objc, listLength etc.}}
        {{64-Bit}            {kein 32-Bit-Limit mehr fuer String-/Listenlaengen}}
        {{Tcl 8}             {int; Shim oder aktuelles TEA/tclconfig}}
        {{Tcl 9}             {nativer Typ in tcl.h}}
        {{Migration}         {#ifndef TCL_SIZE_MAX -- voller Block inkl. GetSizeInt/MODIFIER}}
    }}
    {title "Encoding-Profile (TIP 656)" type table mono 0 content {
        {{strict}             {Default in Tcl 9 -- Fehler bei ungueltigen Bytes}}
        {{replace}            {Ersetzt Bad Bytes durch Replacement Char}}
        {{tcl8}               {8.6-Verhalten -- silently passthrough}}
        {{Aufruf}              {fconfigure $f -profile tcl8}}
        {{global}              {encoding system; encoding convertfrom -profile ...}}
    }}
    {title "Neue Tcl-9-Befehle (9.0.4)" type table mono 1 content {
        {{file home}         {file home ?user?}  1}
        {{file tildeexpand}  {file tildeexpand $path}  1}
        {{lpop / lseq}       {lpop listVar ?index?; lseq 1 10}  1}
        {{lremove}           {lremove listVar ?index …?}  1}
        {{dict getdef}       {dict getdef $d key default}  1}
        {{readFile / writeFile} {Bibliothek (autoload): readFile/writeFile/foreachLine}  1}
        {{tcl::tm::path}     {add/remove/list -- nicht mehr versteckt}  0}
    }}
    {title "Removed / Renamed APIs" type table mono 0 content {
        {{Tcl_Free}          {nicht entfernt -- Speicher weiter Tcl_Alloc/Tcl_Free, nicht malloc}}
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
        {/* Offizieller 8.6/9-Block (core.tcl-lang.org Migrating C extensions) */}
        {#include <tcl.h>}
        {#ifndef TCL_SIZE_MAX}
        {# define Tcl_GetSizeIntFromObj Tcl_GetIntFromObj}
        {# define TCL_SIZE_MAX INT_MAX}
        {# ifndef Tcl_Size}
        {    typedef int Tcl_Size;}
        {# endif}
        {# define TCL_SIZE_MODIFIER ""}
        {#endif}
        {/* Aktuelles TEA/tclconfig setzt Tcl_Size -- eigener typedef oft unnoetig */}
        {int MyCmd(ClientData cd, Tcl_Interp *ip, Tcl_Size objc, Tcl_Obj *const objv[]) { ... }}
    }}
    {title "Stub-Versionsstring (Build-Zeit)" type code content {
        {/* 8.6 und 9: "8.6-" oder "8.6-10" (10 exklusiv). Nicht "8.6" ohne Bindestrich. */}
        {if (Tcl_InitStubs(interp, "8.6-", 0) == NULL) return TCL_ERROR;}
    }}
    {title "Stolperfallen" type hint content {
        {Versionspruefung: $tcl_version ist string -- numerischen Vergleich mit expr {$tcl_version >= 9.0}.}
        {Encoding strict bricht Code der bisher mit Mojibake gelebt hat -- Profile rueckwaertskompatibel waehlen.}
        {pkgIndex.tcl: Init-Funktionsname per [string totitle $pkg] -- nicht hardcodiert.}
        {Referenzen: TIPs 538/656/700 + Poster tcl_migration_poster_v2.pdf.}
    }}
}
