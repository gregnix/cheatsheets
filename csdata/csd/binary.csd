title    "Tcl binary -- Cheat Sheet"
subtitle "binary format/scan, encode/decode, Format-Codes"
sections {
    {title "Vier Befehle" type table mono 1 content {
        {{format}            {binary format SPEC ?ARG ARG ...?  -- baut Byte-String}}
        {{scan}              {binary scan BYTES SPEC ?VAR VAR ...?  -- liest Felder}}
        {{encode}            {binary encode FORMAT BYTES  -- in Text (base64/hex)}}
        {{decode}            {binary decode FORMAT TEXT  -- zurueck zu Bytes}}
    }}
    {title "Numerische Format-Codes" type table mono 1 content {
        {{c}                 {1 Byte signed (char)}}
        {{s S t}             {2 Byte (LE / BE / native)}}
        {{i I n}             {4 Byte (LE / BE / native)}}
        {{w W m}             {8 Byte (LE / BE / native)}}
        {{f r R}             {4 Byte float (native / LE / BE)}}
        {{d q Q}             {8 Byte double (native / LE / BE)}}
        {{*}                 {Wiederholung: i* nimmt alle, c5 nimmt 5}}
    }}
    {title "String-Format-Codes" type table mono 1 content {
        {{a}                 {ASCII -- mit Null-Padding (a10 -> 10 Bytes)}}
        {{A}                 {ASCII -- mit Space-Padding}}
        {{B / b}             {Binary-String "01101001" (B = MSB-first)}}
        {{H / h}             {Hex-String "deadbeef" (H = MSB-first nibble)}}
        {{x N}               {N Null-Bytes einfuegen / ueberspringen}}
        {{X N}               {N Bytes zurueck}}
        {{@N}                {auf Position N springen}}
    }}
    {title "binary format -- Beispiele" type code content {
        {set b [binary format c4 {65 66 67 68}]}
        {# -> "ABCD" (4 Bytes)}
        {set b [binary format a10 "Hello"]}
        {# -> "Hello\x00\x00\x00\x00\x00"}
        {set b [binary format ii 0x1234 0xABCD]}
        {# -> 8 Bytes Little-Endian}
        {set b [binary format S* {1 256 65535}]}
        {# -> 6 Bytes Big-Endian}
    }}
    {title "binary scan -- Beispiele" type code content {
        {binary scan $bytes c4 list}
        {# list -> {65 66 67 68}}
        {binary scan $bytes a10 str}
        {# str -> "Hello\x00\x00\x00\x00\x00"}
        {binary scan $bytes A10 str}
        {# A trimmt nachlaufende Spaces UND Nulls}
        {binary scan $bytes ii a b}
        {# a, b -> Integer aus 8 Bytes}
        {binary scan $bytes "iiH4" w x rest}
        {# 2 Ints + 2 Bytes Hex}
    }}
    {title "encode / decode (Tcl 8.6+)" type code content {
        {# Base64}
        {set b64 [binary encode base64 "Hello World"]}
        {# -> "SGVsbG8gV29ybGQ="}
        {binary decode base64 $b64}
        {# -> "Hello World"}
        {# Hex}
        {binary encode hex "ABC"   ;# -> "414243"}
        {binary decode hex "414243"  ;# -> "ABC"}
        {# uuencode}
        {binary encode uuencode $data}
        {binary decode uuencode $text}
    }}
    {title "Endianness merken" type table mono 0 content {
        {{little (Intel/x86)} {kleinbuchstabig: s, i, w, r, q}}
        {{big (Network)}      {grossbuchstabig: S, I, W, R, Q}}
        {{native (Host)}      {t, n, m, f, d}}
        {{Beispiel 0x1234}    {LE: 34 12  -- BE: 12 34}}
    }}
    {title "Wahl-Hilfe" type table mono 0 content {
        {{Datei lesen binaer} {fconfigure $f -translation binary; binary scan [read $f] ...}}
        {{Network-Protokoll}  {S/I/W (Big-Endian) -- jedes RFC nutzt das}}
        {{Tcl ausserhalb -> File} {binary format -- erzeugt exakte Byte-Folge}}
        {{Hex-Dump erzeugen}   {binary encode hex $bytes}}
        {{Base64 fuer JSON/HTTP} {binary encode base64 $bytes}}
        {{TLV / Header-Felder} {binary scan mit zwei-stufiger SPEC}}
    }}
    {title "Beispiel: PNG-Header lesen" type code content {
        {set f [open image.png rb]}
        {set hdr [read $f 24]; close $f}
        {# PNG-Layout: 8 Magic + 4 Length + 4 ChunkType + 4 Width + 4 Height ...}
        {binary scan $hdr a8Ia4II magic len typ w h}
        {puts "Magic=$magic  Length=$len  Type=$typ  ${w}x${h}"}
        {# Magic = "\x89PNG\r\n\x1a\n" (8 Bytes), typ = "IHDR" (4 Bytes), w/h = 32-bit BE}
    }}
    {title "Stolperfallen" type hint content {
        {Endianness ist DIE haeufigste Fehlerquelle -- BE/LE pro Feld pruefen, nicht raten.}
        {a vs A: a = Null-pad/keep, A = Space-pad und A trimmt beim scan auch \\0!}
        {fconfigure -translation binary VOR dem Lesen setzen, sonst CRLF-Konvertierung verfaelscht Bytes.}
        {scan-Rueckgabe = Anzahl gefuellter VARs -- nicht Anzahl Bytes (mit catch absichern bei Truncation).}
        {* in scan ist greedy bis Ende -- vorhandene weitere Felder werden NICHT verarbeitet.}
    }}
}
