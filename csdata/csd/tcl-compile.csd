title    "Tcl/Tk kompilieren -- Cheat Sheet"
subtitle "Quellbuild, TEA, Stubs, Linux — Kurzreferenz (Handbuch 2026)"
sections {
    {title "Navigation (Thema → Fokus)" type table mono 0 content {
        {{Extension bauen}   {TEA, autoconf → configure, make, Dev-Pakete}}
        {{Tcl/Tk aus Source} {unix/configure, --prefix, make install}}
        {{Tcl 8 → 9 (C)}     {Tcl_Size, Stub-Version, API-Anpassungen}}
        {{Stubs / .so}       {Tcl_InitStubs, libtclstub*.a, USE_TCL_STUBS}}
        {{BAWT / viele Pakete} {07-bawt.md — Build-Automation}}
        {{Android}           {Androwish}}
        {{Starpack / Kit}    {12-packaging.md}}
    }}
    {title "Voraussetzungen (typisch)" type list content {
        {C-Compiler (gcc/clang/MSVC), make}
        {TEA/Autoconf: autoconf, automake, libtool, m4 — erzeugen ./configure aus configure.ac}
        {Alternativ cmake, wenn das Projekt CMakeLists.txt nutzt}
        {tcl-dev / tk-dev passend zur Ziel-Tcl-Version}
        {Für Erweiterungen: tclsh zum Testen, ggf. tk-dev nur wenn Tk gebunden wird}
    }}
    {title "Linux: Dev-Pakete" type code content {
        {# Debian/Ubuntu (Beispiel Tcl 8.6)}
        {sudo apt install build-essential tcl8.6-dev tk8.6-dev autoconf automake libtool cmake}
        ""
        {# Tcl/Tk aus Tarball: configure liegt fertig im unix/-Tree (Autoconf-Lauf beim Release)}
        {cd tcl9.0.x/unix && ./configure --prefix=/opt/tcl9 --enable-shared --enable-threads}
        {make && sudo make install}
    }}
    {title "TEA + autoconf" type table mono 0 content {
        {{configure.ac}      {Eingabe für autoconf (Makros: TEA_INIT, TEA_PATH_TCLCONFIG, …)}}
        {{autoconf}          {generiert das configure-Skript aus configure.ac}}
        {{autoreconf}        {autoreconf -fi  ;# üblich wenn configure fehlt/alt}  1}
        {{./configure}       {nach autoconf: Abhängigkeiten + Makefiles vorbereiten}  1}
    }}
    {title "TEA-Build (Extension)" type table mono 1 content {
        {{configure}         {./configure --with-tcl=/usr/lib  oder  TEA-Pfade}}
        {{make}              {make  ;# baut shared library}}
        {{install}           {sudo make install  ;# oft unter /usr/lib/tcl*}}
        {{test}              {tclsh tests/xxx.test  oder  make test}}
        {{pkgIndex}          {pkgIndex.tcl neben der .so}  0}
    }}
    {title "Stubs (Pflicht für Erweiterungen)" type table mono 0 content {
        {{Tcl_InitStubs}     {Tcl_InitStubs(interp, \"8.6-\", 0)  ;# 8.6 und 9}  1}
        {{Define}            {gcc -DUSE_TCL_STUBS ... -ltclstub8.6}  1}
        {{Link}              {gegen libtclstub*.a, nicht nur -ltcl}}
        {{Zweck}             {gleiche .so mit verschiedenen Tcl-Versionen}}
    }}
    {title "Tcl 8 vs. 9 (C-API)" type table mono 0 content {
        {{Tcl_Size}          {Laengen: int → Tcl_Size (ptrdiff_t, Breite plattformabhaengig)}}
        {{Init-Name}         {Paket_Init muss zu load-Name passen (Tcl 9: case)}}
        {{Shim}              {TCL_SIZE_MAX-Block inkl. GetSizeInt/MODIFIER; TEA setzt Tcl_Size oft}}
    }}
    {title "Extension-Init (Skelett)" type code content {
        {#include <tcl.h>}
        {int Pkg_Init(Tcl_Interp *i){if(!Tcl_InitStubs(i,"8.6-",0))return TCL_ERROR; Tcl_PkgProvide(i,"pkg","1.0"); return TCL_OK;}}
    }}
    {title "Hinweise" type hint content {
        {Vollständiges Handbuch: Projekt tcl-manual (README + Kapitel 01–12).}
        {Pfade unterscheiden sich: Debian nutzt oft /usr/lib/x86_64-linux-gnu/.}
    }}
}
