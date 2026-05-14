# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_OpenFileChannel -- Cheat Sheet"
subtitle "buffered I/O facilities using channels"
sections {
    {title "Synopsis" type code content {
        {Tcl_Channel Tcl_OpenFileChannel(interp, fileName, mode, permissions)}
        {Tcl_Channel Tcl_OpenCommandChannel(interp, argc, argv, flags)}
        {Tcl_Channel Tcl_MakeFileChannel(handle, readOrWrite)}
        {Tcl_Channel Tcl_GetChannel(interp, channelName, modePtr)}
        {int Tcl_GetChannelNames(interp)}
        {int Tcl_GetChannelNamesEx(interp, pattern)}
        {Tcl_RegisterChannel(interp, channel)}
        {int Tcl_UnregisterChannel(interp, channel)}
        {int Tcl_DetachChannel(interp, channel)}
        {int Tcl_IsStandardChannel(channel)}
        {int Tcl_Close(interp, channel)}
        {int Tcl_CloseEx(interp, channel, closeFlags)}
        {Tcl_Size Tcl_ReadChars(channel, readObjPtr, charsToRead, appendFlag)}
        {Tcl_Size Tcl_Read(channel, readBuf, bytesToRead)}
        {Tcl_Size Tcl_GetsObj(channel, lineObjPtr)}
        {Tcl_Size Tcl_Gets(channel, lineRead)}
        {Tcl_Size Tcl_Ungets(channel, input, inputLen, addAtEnd)}
        {Tcl_Size Tcl_WriteObj(channel, writeObjPtr)}
        {Tcl_Size Tcl_WriteChars(channel, charBuf, bytesToWrite)}
        {Tcl_Size Tcl_Write(channel, byteBuf, bytesToWrite)}
        {Tcl_Size Tcl_ReadRaw(channel, readBuf, bytesToRead)}
        {Tcl_Size Tcl_WriteRaw(channel, byteBuf, bytesToWrite)}
        {int Tcl_Eof(channel)}
        {int Tcl_Flush(channel)}
        {int Tcl_InputBlocked(channel)}
        {int Tcl_InputBuffered(channel)}
        {int Tcl_OutputBuffered(channel)}
        {long long Tcl_Seek(channel, offset, seekMode)}
        {long long Tcl_Tell(channel)}
        {int Tcl_TruncateChannel(channel, length)}
        {int Tcl_GetChannelOption(interp, channel, optionName, optionValue)}
        {int Tcl_SetChannelOption(interp, channel, optionName, newValue)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (76x in dieser Page)}
    }}
    {title "See also" type list content {
        {DString(3)}
        {fconfigure(n)}
        {filename(n)}
        {fopen(3)}
        {Tcl_CreateChannel(3)}
    }}
}
