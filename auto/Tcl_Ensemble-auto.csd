# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_Ensemble -- Cheat Sheet"
subtitle "manipulate ensemble commands"
sections {
    {title "Synopsis" type code content {
        {Tcl_Command Tcl_CreateEnsemble(interp, name, namespacePtr, ensFlags)}
        {Tcl_Command Tcl_FindEnsemble(interp, cmdNameObj, flags)}
        {int Tcl_IsEnsemble(token)}
        {int Tcl_GetEnsembleFlags(interp, token, ensFlagsPtr)}
        {int Tcl_SetEnsembleFlags(interp, token, ensFlags)}
        {int Tcl_GetEnsembleMappingDict(interp, token, dictObjPtr)}
        {int Tcl_SetEnsembleMappingDict(interp, token, dictObj)}
        {int Tcl_GetEnsembleParameterList(interp, token, listObjPtr)}
        {int Tcl_SetEnsembleParameterList(interp, token, listObj)}
        {int Tcl_GetEnsembleSubcommandList(interp, token, listObjPtr)}
        {int Tcl_SetEnsembleSubcommandList(interp, token, listObj)}
        {int Tcl_GetEnsembleUnknownHandler(interp, token, listObjPtr)}
        {int Tcl_SetEnsembleUnknownHandler(interp, token, listObj)}
        {int Tcl_GetEnsembleNamespace(interp, token, namespacePtrPtr)}
    }}
    {title "Subcommands" type table mono 1 content {
        {{flags} {flags (read-write)}}
        {{mapping} {mapping dictionary (read-write)}}
        {{formal} {formal pre-subcommand parameter list (read-write)}}
        {{subcommand} {subcommand list (read-write)}}
        {{unknown} {unknown subcommand handler command prefix (read-write)}}
        {{bound} {bound namespace (read-only)}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (16x in dieser Page)}
        {.cargs -- C-Funktions-Argumente (41x in dieser Page)}
    }}
    {title "See also" type list content {
        {namespace(n)}
        {Tcl_DeleteCommandFromToken(3)}
    }}
}
