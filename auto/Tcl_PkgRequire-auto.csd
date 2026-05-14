# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_PkgRequire -- Cheat Sheet"
subtitle "package version control"
sections {
    {title "Synopsis" type code content {
        {const char * Tcl_PkgRequire(interp, name, version, exact)}
        {const char * Tcl_PkgRequireEx(interp, name, version, exact, clientDataPtr)}
        {int Tcl_PkgRequireProc(interp, name, objc, objv, clientDataPtr)}
        {const char * Tcl_PkgPresent(interp, name, version, exact)}
        {const char * Tcl_PkgPresentEx(interp, name, version, exact, clientDataPtr)}
        {int Tcl_PkgProvide(interp, name, version)}
        {int Tcl_PkgProvideEx(interp, name, version, clientData)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (30x in dieser Page)}
    }}
    {title "See also" type list content {
        {package(n)}
        {Tcl_StaticLibrary(3)}
    }}
}
