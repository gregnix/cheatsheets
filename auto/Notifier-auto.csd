# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Notifier -- Cheat Sheet"
subtitle "the event queue and notifier interfaces"
sections {
    {title "Synopsis" type code content {
        {Tcl_CreateEventSource(setupProc, checkProc, clientData)}
        {Tcl_DeleteEventSource(setupProc, checkProc, clientData)}
        {Tcl_SetMaxBlockTime(timePtr)}
        {Tcl_QueueEvent(evPtr, position)}
        {Tcl_ThreadQueueEvent(threadId, evPtr, position)}
        {Tcl_ThreadAlert(threadId)}
        {Tcl_ThreadId Tcl_GetCurrentThread()}
        {Tcl_DeleteEvents(deleteProc, clientData)}
        {void * Tcl_InitNotifier()}
        {Tcl_FinalizeNotifier(clientData)}
        {int Tcl_WaitForEvent(timePtr)}
        {Tcl_AlertNotifier(clientData)}
        {Tcl_SetTimer(timePtr)}
        {int Tcl_ServiceAll()}
        {int Tcl_ServiceEvent(flags)}
        {int Tcl_GetServiceMode()}
        {int Tcl_SetServiceMode(mode)}
        {Tcl_ServiceModeHook(mode)}
        {Tcl_SetNotifier(notifierProcPtr)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (23x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_CreateFileHandler(3)}
        {Tcl_DeleteFileHandler(3)}
        {Tcl_Sleep(3)}
        {Tcl_DoOneEvent(3)}
        {Thread(3)}
    }}
}
