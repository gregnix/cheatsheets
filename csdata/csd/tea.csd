title    "Tcl TEA -- Cheat Sheet"
subtitle "Tcl Extension Architecture: configure.in, Makefile.in, Build"
sections {
    {title "Was ist TEA?" type table mono 0 content {
        {{Was}               {Standard-Build-System fuer Tcl-Erweiterungen (Unix)}}
        {{Basis}             {autoconf + autoheader + Makefile}}
        {{Macros}            {tclconfig/tcl.m4  -- Tcl-spezifische Autoconf-Makros}}
        {{Vorteil}           {portabel, BAWT-tauglich, Standard, viele Pakete nutzen es}}
        {{Nachteil}          {~150 Zeilen Boilerplate in configure.in}}
    }}
    {title "Standard-Layout" type table mono 1 content {
        {{configure.in}      {autoconf-Eingabe (Quelle)}}
        {{Makefile.in}       {make-Template (configure substituiert Vars)}}
        {{tclconfig/}        {tcl.m4 + install-sh + config.guess/sub}}
        {{generic/}          {C-Quellen + Header (.c, .h)}}
        {{library/}          {Tcl-Skripte}}
        {{tests/}            {tcltest-Suiten}}
        {{pkgIndex.tcl.in}   {pkgIndex-Template (mit @VAR@-Platzhaltern)}}
    }}
    {title "Build-Sequenz (Anwender)" type code content {
        {autoconf            ;# wenn configure fehlt}
        {./configure --prefix=/usr/local --with-tcl=/usr/lib/tcl8.6}
        {make}
        {make test           ;# fuehrt tcltest aus}
        {sudo make install   ;# legt .so + .tcl + pkgIndex.tcl ab}
    }}
    {title "configure.in -- Mindest-Skelett" type code content {
        {AC_INIT([myext], [1.0])}
        {TEA_INIT()}
        {AC_CONFIG_AUX_DIR(tclconfig)}
        {TEA_PATH_TCLCONFIG}
        {TEA_LOAD_TCLCONFIG}
        {TEA_PREFIX}
        {TEA_SETUP_COMPILER}
        {TEA_ADD_SOURCES([myext.c])}
        {TEA_ADD_HEADERS([])}
        {TEA_ADD_INCLUDES([])}
        {TEA_ADD_LIBS([])}
        {TEA_PUBLIC_TCL_HEADERS}
        {TEA_ENABLE_THREADS}
        {TEA_ENABLE_SHARED}
        {TEA_CONFIG_CFLAGS}
        {TEA_ENABLE_SYMBOLS}
        {AC_OUTPUT([Makefile pkgIndex.tcl])}
    }}
    {title "Wichtige TEA_*-Makros" type table mono 1 content {
        {{TEA_INIT}          {Initialisiert TEA-Umgebung (call zuerst!)}}
        {{TEA_ADD_SOURCES}   {C-Dateien fuer das Paket}}
        {{TEA_ADD_HEADERS}   {Header zum Installieren}}
        {{TEA_ADD_INCLUDES}  {-I Pfade beim Compile}}
        {{TEA_ADD_LIBS}      {-l Libraries beim Link}}
        {{TEA_PATH_X}        {Sucht X11-Header (fuer Tk-Erw.)}}
        {{TEA_PRIVATE_TCL_HEADERS} {Zugriff auf tclInt.h notwendig?}}
        {{TEA_ENABLE_THREADS} {Build mit pthread/Tcl-Threads}}
    }}
    {title "Makefile.in -- Standard-Targets" type table mono 1 content {
        {{all}               {default -- baut .so}}
        {{libraries}         {nur die Shared-Library}}
        {{install}           {.so + .tcl + pkgIndex installieren}}
        {{install-libraries} {nur Libraries}}
        {{test}              {ruft tcltest auf}}
        {{clean}             {.o, .so, Makefile-Reste}}
        {{distclean}         {clean + configure-Output}}
        {{shell}             {tclsh mit -load des Pakets}}
    }}
    {title "Stub-Build" type code content {
        {# In configure.in:  TEA_PUBLIC_TCL_HEADERS  +  TEA_LOAD_TCLCONFIG}
        {# In C-Code:}
        {#define USE_TCL_STUBS}
        {#include <tcl.h>}
        {/* Init-Funktion */}
        "DLLEXPORT int Myext_Init(Tcl_Interp *interp) {"
        {    if (Tcl_InitStubs(interp, "8.6-", 0) == NULL) return TCL_ERROR;}
        {    Tcl_PkgProvide(interp, "myext", "1.0");}
        {    return TCL_OK;}
        "}"
    }}
    {title "Init-Funktionsname" type table mono 0 content {
        {{Regel}             {[string totitle $pkgName] + "_Init"}}
        {{myext}             {Myext_Init}}
        {{my_ext}            {My_ext_Init  -- Achtung Underscore-Mapping}}
        {{TclMyEXT}          {Tclmyext_Init  -- Tcl titlecase einmal}}
        {{Pruefung}          {nm libmyext.so | grep _Init}}
    }}
    {title "BAWT-Anbindung (Windows)" type table mono 0 content {
        {{Was}               {BAWT = Build All With Tcl, Windows-Build via MinGW/MSVC}}
        {{TEA-Kompatibilitaet} {kein autoconf, BAWT generiert eigenes Build}}
        {{Tcl_Size shim}     {#ifndef TCL_SIZE_MAX -- nicht #ifndef Tcl_Size; TEA setzt Tcl_Size oft selbst}}
        {{Stub-Bibliothek}   {libtclstub.a (MinGW) vs. tclstub.lib (MSVC)}}
        {{Falle}             {kein _snprintf bei Mix MinGW-Stub + MSVC-Build}}
    }}
    {title "Stolperfallen" type hint content {
        {Generierte configure NICHT mit autoconf neu bauen ohne autoreconf -- Macros koennen abweichen.}
        {TEA_ADD_INCLUDES braucht "-I/path" ALS STRING -- nicht den Pfad nackt.}
        {pkgIndex.tcl.in nutzt @PACKAGE_NAME@ und @PACKAGE_VERSION@ -- AC_OUTPUT substituiert.}
        {Init-Funktionsname IMMER per [string totitle $pkg] _Init -- haendisch hardcodiert ist Bug.}
        {make install legt .so unter @libdir@/@PACKAGE_NAME@@PACKAGE_VERSION@ ab -- KEIN Bindestrich.}
    }}
}
