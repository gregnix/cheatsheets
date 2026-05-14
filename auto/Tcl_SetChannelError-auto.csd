# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_SetChannelError -- Cheat Sheet"
subtitle "functions to create/intercept Tcl errors by channel drivers."
sections {
    {title "Synopsis" type code content {
        {Tcl_SetChannelError(chan, msg)}
        {Tcl_SetChannelErrorInterp(interp, msg)}
        {Tcl_GetChannelError(chan, msgPtr)}
        {Tcl_GetChannelErrorInterp(interp, msgPtr)}
    }}
    {title "Subcommands" type table mono 1 content {
        {{Tcl_DriverInputProc} {Tcl_DriverInputProc}}
        {{Tcl_DriverOutputProc} {Tcl_DriverOutputProc}}
        {{Tcl_DriverWideSeekProc} {Tcl_DriverWideSeekProc}}
        {{Tcl_DriverSetOptionP...} {Tcl_DriverSetOptionProc}}
        {{Tcl_DriverGetOptionP...} {Tcl_DriverGetOptionProc}}
        {{Tcl_DriverWatchProc} {Tcl_DriverWatchProc}}
        {{Tcl_DriverBlockModeP...} {Tcl_DriverBlockModeProc}}
        {{Tcl_DriverGetHandleP...} {Tcl_DriverGetHandleProc}}
        {{Tcl_DriverHandlerProc} {Tcl_DriverHandlerProc}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (8x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_Close(3)}
        {Tcl_OpenFileChannel(3)}
        {Tcl_SetErrno(3)}
    }}
}
