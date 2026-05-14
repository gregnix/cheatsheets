# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "zlib -- Cheat Sheet"
subtitle "Compression and decompression operations"
sections {
    {title "Synopsis" type code content {
        {zlib subcommand arg ...}
    }}
    {title "Subcommands (1/2)" type table mono 1 content {
        {{comment} {comment}}
        {{crc} {crc}}
        {{filename} {filename}}
        {{os} {os}}
        {{size} {size}}
        {{time} {time}}
        {{type} {type}}
        {{comment} {comment}}
        {{crc} {crc}}
        {{filename} {filename}}
        {{os} {os}}
        {{time} {time}}
        {{type} {type}}
        {{zlib} {zlib compress string ?level?}}
        {{zlib} {zlib decompress string ?bufferSize?}}
        {{zlib} {zlib deflate string ?level?}}
        {{zlib} {zlib gunzip string ?-headerVar varName?}}
        {{zlib} {zlib gzip string ?-level level? ?-header dict?}}
        {{zlib} {zlib inflate string ?bufferSize?}}
        {{compress} {compress}}
        {{decompress} {decompress}}
        {{deflate} {deflate}}
        {{gunzip} {gunzip}}
        {{gzip} {gzip}}
        {{inflate} {inflate}}
    }}
    {title "Subcommands (2/2)" type table mono 1 content {
        {{zlib} {zlib push mode channel ?options ...?}}
        {{zlib} {zlib stream compress ?-dictionary bindata? ?-level level?}}
        {{zlib} {zlib stream decompress ?-dictionary bindata?}}
        {{zlib} {zlib stream deflate ?-dictionary bindata? ?-level level?}}
        {{zlib} {zlib stream gunzip}}
        {{zlib} {zlib stream gzip ?-header header? ?-level level?}}
        {{zlib} {zlib stream inflate ?-dictionary bindata?}}
        {{zlib} {zlib stream mode ?options?}}
        {{zlib} {zlib adler32 string ?initValue?}}
        {{zlib} {zlib crc32 string ?initValue?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (57x in dieser Page)}
        {.optarg -- Optional Argument (7x in dieser Page)}
    }}
    {title "See also" type list content {
        {binary(n)}
        {chan(n)}
        {encoding(n)}
        {Tcl_ZlibDeflate(3)}
    }}
    {title "Example" type code content {
        {set binData [encoding convertto utf-8 $string]
set compData [zlib compress $binData]}
        {}
        {set binData [zlib decompress $compData]
set string [encoding convertfrom utf-8 $binData]}
        {}
        {set strm [zlib stream compress]
$strm put [encoding convertto utf-8 $string]
# ...
$strm finalize
set compData [$strm get]
$strm close}
    }}
}
