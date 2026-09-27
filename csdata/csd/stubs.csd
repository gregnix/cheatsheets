title    "Tcl Stubs -- Cheat Sheet"
subtitle "Stub-Mechanismus, Tcl_InitStubs, Tcl_Size, Versionsstring"
sections {
    {title "Was sind Stubs?" type table mono 0 content {
        {{Problem}           {C-Erweiterung haengt an exakter Tcl-Version (ABI)}}
        {{Loesung}           {Stubs = Indirektion ueber Funktionstabelle}}
        {{Effekt}            {kein Link gegen eine Tcl-so; ein Binary fuer 8.6 und 9 nur wenn die ABI passt}}
        {{Kosten}            {minimaler Overhead (1 Pointer-Lookup pro API-Call)}}
        {{Sichtbar}          {ldd ext.so zeigt KEIN libtcl mehr}}
    }}
    {title "C-Code -- Stubs aktivieren" type code content {
        {/* VOR jeder tcl.h-Inklusion: */}
        {#define USE_TCL_STUBS}
        {#include <tcl.h>}
        {/* Bei Tk-Erweiterungen zusaetzlich: */}
        {#define USE_TK_STUBS}
        {#include <tk.h>}
    }}
    {title "Init-Funktion -- Pflicht" type code content {
        "DLLEXPORT int Myext_Init(Tcl_Interp *interp) {"
        {    /* IMMER zuerst InitStubs */}
        {    if (Tcl_InitStubs(interp, "8.6-", 0) == NULL) return TCL_ERROR;}
        {    /* Tk-Erw. zusaetzlich: */}
        {    /* if (Tk_InitStubs(interp, "8.6-", 0) == NULL) return TCL_ERROR; */}
        {    Tcl_PkgProvide(interp, "myext", "1.0");}
        {    /* Befehle registrieren ... */}
        {    return TCL_OK;}
        "}"
    }}
    {title "Versionsstring (3-stufig)" type table mono 1 content {
        {{"8.6"}             {Mindestens 8.6 -- aber NICHT 9.x}}
        {{"8.6-"}            {8.6 oder hoeher (offen, inkl. 9.x)}}
        {{"9.0"}             {Mindestens 9.0}}
        {{Empfehlung}        {fuer Tcl 8.6+9.0-faehig: "8.6-"}}
        {{Falle Tcl 9}       {package require Tk 8.6 wird abgelehnt; Stubs analog: "8.6" matcht 9 NICHT}}
    }}
    {title "Build -- Library zum Linken" type table mono 1 content {
        {{Linux libtclstub.a} {-ltclstub8.6 / -ltclstub9.0}}
        {{Windows MinGW}     {-ltclstub86 (libtclstub86.a)}}
        {{Windows MSVC}      {tclstub86.lib oder tclstub90.lib}}
        {{Tk-Stubs}          {-ltkstub8.6 / -ltkstub9.0}}
        {{ohne Stubs}        {-ltcl8.6 + ldd-Bindung an Version}}
    }}
    {title "Tcl_Size (TIP 538)" type code content {
        {/* Offizieller Shim; Guard TCL_SIZE_MAX, nicht Tcl_Size. */}
        {#include <tcl.h>}
        {#ifndef TCL_SIZE_MAX}
        {# define Tcl_GetSizeIntFromObj Tcl_GetIntFromObj}
        {# define TCL_SIZE_MAX INT_MAX}
        {# ifndef Tcl_Size}
        {    typedef int Tcl_Size;}
        {# endif}
        {# define TCL_SIZE_MODIFIER ""}
        {#endif}
        {/* TEA/tclconfig aktuell: Tcl_Size kommt vom Build, typedef oft unnoetig */}
        {/* Signatur mit Tcl_Size objc: nur an Tcl_CreateObjCommand2 uebergeben */}
        "int MyCmd2(ClientData cd, Tcl_Interp *ip, Tcl_Size objc, Tcl_Obj *const objv[]) {"
        {    /* objc, listLength, indices: alle Tcl_Size in Tcl 9 */}
        {    return TCL_OK;}
        "}"
    }}
    {title "Befehle registrieren" type code content {
        {/* Klassisch: int objc -- Tcl_CreateObjCommand (8.6 und 9) */}
        {int MyCmd(ClientData cd, Tcl_Interp *ip, int objc, Tcl_Obj *const objv[]) { ... }}
        {Tcl_CreateObjCommand(interp, "myext::cmd", MyCmd, NULL, NULL);}
        {/* Tcl 9: Tcl_Size objc -- nur Tcl_CreateObjCommand2 (nicht dieselbe Proc) */}
        {int MyCmd2(ClientData cd, Tcl_Interp *ip, Tcl_Size objc, Tcl_Obj *const objv[]) { ... }}
        {Tcl_CreateObjCommand2(interp, "myext::cmd", MyCmd2, NULL, NULL);}
        {/* Ensemble: */}
        {Tcl_Namespace *ns = Tcl_CreateNamespace(interp, "myext", NULL, NULL);}
        {Tcl_CreateEnsemble(interp, "myext", ns, 0);}
    }}
    {title "Diagnose / Pruefung" type table mono 1 content {
        {{ldd / dumpbin}     {ldd ext.so | grep tcl  -- sollte LEER sein}}
        {{nm / dumpbin}      {nm ext.so | grep _Init  -- Init-Funktion sichtbar?}}
        {{Tcl pkg pruefen}   {package require myext  -- laedt Stubs-faehig?}}
        {{tcl::pkgconfig}    {tcl::pkgconfig list  -- zeigt verfuegbare Keys (z.B. threaded, debug); 'stubs' ist KEIN Key}}
        {{interp-Test}       {echo 'load ./libmyext.so myext' | tclsh   ;# 'tclsh -c' existiert NICHT}}
    }}
    {title "Fallstricke -- pkgIndex" type code content {
        {# pkgIndex.tcl.in -- WICHTIG: load + package require}
        {package ifneeded myext 1.0 [list load [file join $dir libmyext1.0.so] Myext]}
        {# 2. Param "Myext" muss MATCHEN dem _Init-Suffix (vor _Init)}
        {# Falsch: Myext_Init im C-Code aber load ... myEXT  -> "no Tcl_PkgProvide"}
    }}
    {title "Stolperfallen" type hint content {
        {USE_TCL_STUBS muss VOR jedem #include <tcl.h> stehen -- sonst wird tcl.h ohne Stub-Definitionen geladen.}
        {Init-Funktion DLLEXPORT (oder __declspec(dllexport)) -- ohne nicht via load erreichbar.}
        {Tcl_InitStubs("8.6") matcht Tcl 9 NICHT -- "8.6-" verwenden fuer 8.6+9-Kompatibilitaet.}
        {libtclstub*.a beim LINKEN angeben (nicht libtcl*.so) -- sonst doch dynamische Bindung.}
        {Mix MinGW-Stub mit MSVC-Build: undefined reference _snprintf etc. -- konsistent eine Toolchain.}
        {Tcl 9 bricht ABI (Tcl_Size, Encoding): Stubs ersetzen kein Re-Compile, wenn die Signaturen anders sind.}
    }}
}
