# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_CreateAlias -- Cheat Sheet"
subtitle "manage multiple Tcl interpreters, aliases and hidden commands"
sections {
    {title "Synopsis" type code content {
        {int Tcl_IsSafe(interp)}
        {Tcl_Interp * Tcl_CreateChild(interp, name, isSafe)}
        {Tcl_Interp * Tcl_GetChild(interp, name)}
        {Tcl_Interp * Tcl_GetParent(interp)}
        {int Tcl_GetInterpPath(interp, childInterp)}
        {int Tcl_CreateAlias(childInterp, childCmd, targetInterp, targetCmd, argc, argv)}
        {int Tcl_CreateAliasObj(childInterp, childCmd, targetInterp, targetCmd, objc, objv)}
        {int Tcl_GetAliasObj(interp, childCmd, targetInterpPtr, targetCmdPtr, objcPtr, objvPtr)}
        {int Tcl_ExposeCommand(interp, hiddenCmdName, cmdName)}
        {int Tcl_HideCommand(interp, cmdName, hiddenCmdName)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (33x in dieser Page)}
    }}
    {title "See also" type list content {
        {interp(n)}
    }}
}
