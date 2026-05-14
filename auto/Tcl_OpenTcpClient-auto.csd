# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_OpenTcpClient -- Cheat Sheet"
subtitle "procedures to open channels using TCP sockets"
sections {
    {title "Synopsis" type code content {
        {Tcl_Channel Tcl_OpenTcpClient(interp, port, host, myaddr, myport, async)}
        {Tcl_Channel Tcl_MakeTcpClientChannel(sock)}
        {Tcl_Channel Tcl_OpenTcpServer(interp, port, myaddr, proc, clientData)}
        {Tcl_Channel Tcl_OpenTcpServerEx(interp, service, myaddr, flags, backlog, proc, clientData)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (19x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tcl_OpenFileChannel(3)}
        {Tcl_RegisterChannel(3)}
        {vwait(n)}
    }}
}
