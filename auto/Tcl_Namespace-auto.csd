# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_Namespace -- Cheat Sheet"
subtitle "manipulate namespaces"
sections {
    {title "Synopsis" type code content {
        {Tcl_Namespace * Tcl_CreateNamespace(interp, name, clientData, deleteProc)}
        {Tcl_DeleteNamespace(nsPtr)}
        {int Tcl_AppendExportList(interp, nsPtr, objPtr)}
        {int Tcl_Export(interp, nsPtr, pattern, resetListFirst)}
        {int Tcl_Import(interp, nsPtr, pattern, allowOverwrite)}
        {int Tcl_ForgetImport(interp, nsPtr, pattern)}
        {Tcl_Namespace * Tcl_GetCurrentNamespace(interp)}
        {Tcl_Namespace * Tcl_GetGlobalNamespace(interp)}
        {Tcl_Namespace * Tcl_FindNamespace(interp, name, contextNsPtr, flags)}
        {Tcl_Command Tcl_FindCommand(interp, name, contextNsPtr, flags)}
        {Tcl_Obj * Tcl_GetNamespaceUnknownHandler(interp, nsPtr)}
        {int Tcl_SetNamespaceUnknownHandler(interp, nsPtr, handlerPtr)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (34x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_CreateCommand(3)}
        {Tcl_ListObjAppendList(3)}
        {Tcl_SetVar(3)}
    }}
}
