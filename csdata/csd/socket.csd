title    "Tcl socket -- Cheat Sheet"
subtitle "TCP-Sockets: Client, Server, async, fileevent, TLS"
sections {
    {title "Drei Modi" type table mono 0 content {
        {{Client (sync)}     {socket HOST PORT  -- blockiert bis verbunden}}
        {{Client (async)}    {socket -async HOST PORT  -- writable-event signalisiert ready}}
        {{Server}            {socket -server CALLBACK PORT  -- jeder Connect ruft CALLBACK}}
        {{Unix-Domain}       {nicht in 8.6.18 / 9.0.4 -- kein socket -domain unix}}
    }}
    {title "Client (synchron)" type code content {
        {set s [socket localhost 8080]}
        {fconfigure $s -translation crlf -buffering line}
        {puts $s "GET / HTTP/1.0"}
        {puts $s ""}
        {flush $s}
        {set response [read $s]}
        {close $s}
    }}
    {title "Client (asynchron)" type code content {
        {set s [socket -async server.example.com 443]}
        {# WICHTIG: erst auf Verbindung warten}
        {fileevent $s writable [list onConnected $s]}
        "proc onConnected {s} {"
        {    fileevent $s writable {}}
        {    set err [fconfigure $s -error]}
        {    if {$err ne ""} { puts "fail: $err"; close $s; return }}
        {    puts $s "Hello"; flush $s}
        "}"
    }}
    {title "Server" type code content {
        {socket -server acceptClient 8080}
        "proc acceptClient {chan host port} {"
        {    puts "neue Verbindung von $host:$port"}
        {    fconfigure $chan -translation auto -buffering line -blocking 0}
        {    fileevent $chan readable [list serveOne $chan]}
        "}"
        "proc serveOne {chan} {"
        "    if {[gets $chan line] < 0} {"
        {        if {[eof $chan]} { close $chan; return }}
        {        return  ;# noch nicht ganze Zeile da}
        "    }"
        {    puts $chan "echo: $line"}
        "}"
        {vwait forever}
    }}
    {title "fconfigure -- Socket-Optionen" type table mono 1 content {
        {{-blocking}         {0/1 -- non-blocking I/O fuer Eventloop}}
        {{-buffering}        {none | line | full -- Schreib-Puffer}}
        {{-translation}      {auto | binary | crlf | lf | cr  (oder Paar fuer in/out)}}
        {{-encoding}         {utf-8 | iso8859-1 | ... -- nicht binary (Tcl 9 unbekannt)}}
        {{-error}            {Async-Verbindungsstatus (leer = OK)}}
        {{-peername}         {{IP HOSTNAME PORT}}}
        {{-sockname}         {{IP HOSTNAME PORT}  -- lokale Seite}}
        {{-keepalive}        {0/1 -- Tcl 9.0; nicht in 8.6.18}}
    }}
    {title "Wichtige Socket-Pattern" type table mono 1 content {
        {{Read+EOF}          {if {[gets $chan line] < 0} { if {[eof $chan]} {...} }}}
        {{Binaer}            {fconfigure $chan -translation binary  ;# vor Read/Write}}
        {{Timeout (async)}   {set s [socket -async H P]; after 5000 [list set ::wait timeout]; fileevent $s writable [list set ::wait ok]; vwait ::wait}}
        {{Pipelining}        {-buffering full + flush am Ende}}
        {{Half-close}        {chan close $s write  -- schliesst Schreib-Seite, sendet TCP-FIN; Remote sieht EOF aber wir koennen weiterlesen}}
    }}
    {title "Server -- iterativer Aufbau" type code content {
        "proc startServer {port} {"
        {    set listener [socket -server [list onAccept] $port]}
        {    puts "lausche auf [fconfigure $listener -sockname]"}
        {    return $listener}
        "}"
        "proc onAccept {chan host port} {"
        {    fconfigure $chan -blocking 0 -buffering line}
        {    fileevent $chan readable [list onData $chan]}
        "}"
        {set L [startServer 8080]}
        {vwait forever}
    }}
    {title "TLS-Variante" type code content {
        {package require tls}
        {# Client}
        {set s [tls::socket -require 1 -cafile /etc/ssl/certs/ca.pem host 443]}
        {# Server}
        {tls::socket -server acceptClient -certfile cert.pem -keyfile key.pem 8443}
        {# tls::status $s  -- Cipher, Cert-Details}
    }}
    {title "Diagnose" type code content {
        {# Lokale + Remote-Adresse}
        {fconfigure $s -peername    ;# {93.184.216.34 example.com 80}}
        {fconfigure $s -sockname    ;# {127.0.0.1 lxpro 54321}}
        {# Async-Connect-Status}
        {set err [fconfigure $s -error]   ;# leer = OK}
    }}
    {title "Stolperfallen" type hint content {
        {-async erfordert IMMER fileevent writable + -error pruefen -- sonst writes ins Leere.}
        {gets im Non-Blocking-Mode kann -1 zurueckgeben OHNE EOF (warten auf mehr Bytes); eof $chan vorher pruefen.}
        {flush ist NICHT optional bei -buffering full -- vor read auf Antwort flush.}
        {Listener beim Shutdown close -- sonst bleibt der Port in LISTEN. TIME_WAIT betrifft geschlossene Verbindungen, nicht den Listener.}
        {-translation crlf vs auto: HTTP/SMTP brauchen crlf, sonst gibts seltsame Hangs.}
    }}
}
