# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_Hash -- Cheat Sheet"
subtitle "procedures to manage hash tables"
sections {
    {title "Synopsis" type code content {
        {Tcl_InitHashTable(tablePtr, keyType)}
        {Tcl_InitCustomHashTable(tablePtr, keyType, typePtr)}
        {Tcl_InitObjHashTable(tablePtr)}
        {Tcl_DeleteHashTable(tablePtr)}
        {Tcl_HashEntry * Tcl_CreateHashEntry(tablePtr, key, newPtr)}
        {Tcl_HashEntry * Tcl_AttemptCreateHashEntry(tablePtr, key, newPtr)}
        {Tcl_DeleteHashEntry(entryPtr)}
        {Tcl_HashEntry * Tcl_FindHashEntry(tablePtr, key)}
        {void * Tcl_GetHashValue(entryPtr)}
        {Tcl_SetHashValue(entryPtr, value)}
        {void * Tcl_GetHashKey(tablePtr, entryPtr)}
        {Tcl_HashEntry * Tcl_FirstHashEntry(tablePtr, searchPtr)}
        {Tcl_HashEntry * Tcl_NextHashEntry(searchPtr)}
        {char * Tcl_HashStats(tablePtr)}
    }}
    {title "Subcommands" type table mono 1 content {
        {{TCL_STRING_KEYS} {TCL_STRING_KEYS}}
        {{TCL_ONE_WORD_KEYS} {TCL_ONE_WORD_KEYS}}
        {{TCL_CUSTOM_TYPE_KEYS} {TCL_CUSTOM_TYPE_KEYS}}
        {{TCL_CUSTOM_PTR_KEYS} {TCL_CUSTOM_PTR_KEYS}}
        {{other} {other}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (25x in dieser Page)}
    }}
    {title "See also" type list content {
        {Dict(3)}
    }}
}
