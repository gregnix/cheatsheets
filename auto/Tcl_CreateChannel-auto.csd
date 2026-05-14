# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_CreateChannel -- Cheat Sheet"
subtitle "procedures for creating and manipulating channels"
sections {
    {title "Synopsis" type code content {
        {Tcl_Channel Tcl_CreateChannel(typePtr, channelName, instanceData, mask)}
        {void * Tcl_GetChannelInstanceData(channel)}
        {const Tcl_ChannelType * Tcl_GetChannelType(channel)}
        {const char * Tcl_GetChannelName(channel)}
        {int Tcl_GetChannelHandle(channel, direction, handlePtr)}
        {Tcl_ThreadId Tcl_GetChannelThread(channel)}
        {int Tcl_GetChannelMode(channel)}
        {int Tcl_RemoveChannelMode(interp, channel, mode)}
        {int Tcl_GetChannelBufferSize(channel)}
        {Tcl_SetChannelBufferSize(channel, size)}
        {Tcl_NotifyChannel(channel, mask)}
        {int Tcl_BadChannelOption(interp, optionName, optionList)}
        {int Tcl_IsChannelShared(channel)}
        {int Tcl_IsChannelRegistered(interp, channel)}
        {int Tcl_IsChannelExisting(channelName)}
        {Tcl_CutChannel(channel)}
        {Tcl_SpliceChannel(channel)}
        {Tcl_ClearChannelHandlers(channel)}
        {int Tcl_ChannelBuffered(channel)}
        {const char * Tcl_ChannelName(typePtr)}
        {Tcl_ChannelTypeVersion Tcl_ChannelVersion(typePtr)}
        {Tcl_DriverBlockModeProc * Tcl_ChannelBlockModeProc(typePtr)}
        {Tcl_DriverClose2Proc * Tcl_ChannelClose2Proc(typePtr)}
        {Tcl_DriverInputProc * Tcl_ChannelInputProc(typePtr)}
        {Tcl_DriverOutputProc * Tcl_ChannelOutputProc(typePtr)}
        {Tcl_DriverWideSeekProc * Tcl_ChannelWideSeekProc(typePtr)}
        {Tcl_DriverThreadActionProc * Tcl_ChannelThreadActionProc(typePtr)}
        {Tcl_DriverTruncateProc * Tcl_ChannelTruncateProc(typePtr)}
        {Tcl_DriverSetOptionProc * Tcl_ChannelSetOptionProc(typePtr)}
        {Tcl_DriverGetOptionProc * Tcl_ChannelGetOptionProc(typePtr)}
        {Tcl_DriverWatchProc * Tcl_ChannelWatchProc(typePtr)}
        {Tcl_DriverGetHandleProc * Tcl_ChannelGetHandleProc(typePtr)}
        {Tcl_DriverFlushProc * Tcl_ChannelFlushProc(typePtr)}
        {Tcl_DriverHandlerProc * Tcl_ChannelHandlerProc(typePtr)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (46x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_Close(3)}
        {Tcl_OpenFileChannel(3)}
        {Tcl_SetErrno(3)}
        {Tcl_QueueEvent(3)}
        {Tcl_StackChannel(3)}
        {Tcl_GetStdChannel(3)}
    }}
}
