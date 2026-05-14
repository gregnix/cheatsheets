# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Threads -- Cheat Sheet"
subtitle "Tcl thread support"
sections {
    {title "Synopsis" type code content {
        {Tcl_ConditionNotify(condPtr)}
        {Tcl_ConditionWait(condPtr, mutexPtr, timePtr)}
        {Tcl_ConditionFinalize(condPtr)}
        {void * Tcl_GetThreadData(keyPtr, size)}
        {Tcl_MutexLock(mutexPtr)}
        {Tcl_MutexUnlock(mutexPtr)}
        {Tcl_MutexFinalize(mutexPtr)}
        {int Tcl_CreateThread(idPtr, proc, clientData, stackSize, flags)}
        {int Tcl_JoinThread(id, result)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (17x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_GetCurrentThread(3)}
        {Tcl_ThreadQueueEvent(3)}
        {Tcl_ThreadAlert(3)}
        {Tcl_ExitThread(3)}
        {Tcl_FinalizeThread(3)}
        {Tcl_CreateThreadExitHandler(3)}
        {Tcl_DeleteThreadExitHandler(3)}
    }}
}
