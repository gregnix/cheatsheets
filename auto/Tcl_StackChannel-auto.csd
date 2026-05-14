# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_StackChannel -- Cheat Sheet"
subtitle "manipulate stacked I/O channels"
sections {
    {title "Synopsis" type code content {
        {Tcl_Channel Tcl_StackChannel(interp, typePtr, clientData, mask, channel)}
        {int Tcl_UnstackChannel(interp, channel)}
        {Tcl_Channel Tcl_GetStackedChannel(channel)}
        {Tcl_Channel Tcl_GetTopChannel(channel)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (9x in dieser Page)}
    }}
    {title "See also" type list content {
        {Notifier(3)}
        {Tcl_CreateChannel(3)}
        {Tcl_OpenFileChannel(3)}
        {vwait(n)}
    }}
}
