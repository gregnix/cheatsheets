# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "chan -- Cheat Sheet"
subtitle "Read, write and manipulate channels"
sections {
    {title "Synopsis" type code content {
        {chan option ?arg arg? ...}
    }}
    {title "Subcommands (1/2)" type table mono 1 content {
        {{auto} {auto}}
        {{binary} {binary}}
        {{cr} {cr}}
        {{crlf} {crlf}}
        {{lf} {lf}}
        {{read} {chan read channel numChars}}
        {{read} {chan read channel}}
        {{start} {start}}
        {{current} {current}}
        {{end} {end}}
        {{blocked} {chan blocked channel}}
        {{close} {chan close channel ?direction?}}
        {{configure} {chan configure channel ?optionName? ?value? ?optionName value?...}}
        {{copy} {chan copy inputChan outputChan ?-size size? ?-command callback?}}
        {{create} {chan create mode cmdPrefix}}
        {{eof} {chan eof channel}}
        {{event} {chan event channel event ?script?}}
        {{flush} {chan flush channel}}
        {{gets} {chan gets channel ?varName?}}
        {{isbinary} {chan isbinary channel}}
        {{names} {chan names ?pattern?}}
        {{pending} {chan pending mode channel}}
        {{pipe} {chan pipe}}
        {{pop} {chan pop channel}}
        {{postevent} {chan postevent channel eventSpec}}
    }}
    {title "Subcommands (2/2)" type table mono 1 content {
        {{push} {chan push channel cmdPrefix}}
        {{puts} {chan puts ?-nonewline? ?channel? string}}
        {{read} {chan read}}
        {{read} {chan read ?-nonewline? channel}}
        {{seek} {chan seek channel offset ?origin?}}
        {{tell} {chan tell channel}}
        {{truncate} {chan truncate channel ?length?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (36x in dieser Page)}
        {.optarg -- Optional Argument (11x in dieser Page)}
        {.optdot -- Variadic Argument (1x in dieser Page)}
    }}
    {title "See also" type list content {
        {close(n)}
        {eof(n)}
        {fblocked(n)}
        {fconfigure(n)}
        {fcopy(n)}
        {file(n)}
        {fileevent(n)}
        {flush(n)}
        {gets(n)}
        {open(n)}
        {puts(n)}
        {read(n)}
        {seek(n)}
        {socket(n)}
        {tell(n)}
        {refchan(n)}
        {transchan(n)}
        {Tcl_StandardChannels(3)}
    }}
    {title "Example" type code content {
        {chan configure stdout -buffering none}
        {}
        {set f [open somefile.txt r+]
chan configure $f -encoding cp1252
set offset 0
# Search for string "FOOBAR" in the file
while {[chan gets $f line] >= 0} {
    set idx [string first FOOBAR $line]
    if {$idx >= 0} {
        # Found it; rewrite line
        chan seek $f [expr {$offset + $idx}]
        chan puts -nonewline $f BARFOO
        # Skip to end of following line, and truncate
        chan gets $f
        chan gets $f
        chan truncate $f
        # Stop searching the file now
        break
    }
    # Save offset of start of next line for later
    set offset [chan tell $f]
}
chan close $f}
        {}
        {chan puts -nonewline "Please type your name: "
chan flush stdout
chan gets stdin name
chan puts "Hello there, $name!"}
        {}
        {set chan [open "some.file.txt"]
set lineNumber 0
while {[chan gets $chan line] >= 0} {
    chan puts "[incr lineNumber]: $line"
}
chan close $chan}
        {}
        {proc GetData {chan} {
    set data [chan read $chan]
    chan puts "[string length $data] $data"
    if {[chan eof $chan]} {
        chan event $chan readable {}
    }
}
chan configure $chan -blocking 0 -translation binary
chan event $chan readable [list GetData $chan]}
        {}
        {proc GetData {chan} {
    if {[chan gets $chan line] >= 0} {
        chan puts $line
    }
    if {[chan eof $chan]} {
        chan close $chan
    }
}
chan configure $chan -blocking 0 -buffering line -translation crlf
chan event $chan readable [list GetData $chan]}
        {}
        {# This is a very simple logger...
proc log {message} {
    chan puts stdout $message
}
# This is called whenever a new client connects to the server
proc connect {chan host port} {
    set clientName [format <%s:%d> $host $port]
    log "connection from $clientName"
    chan configure $chan -blocking 0 -buffering line
    chan event $chan readable [list echoLine $chan $clientName]
}
# This is called whenever either at least one byte of input
# data is available, or the channel was closed by the client.
proc echoLine {chan clientName} {
    chan gets $chan line
    if {[chan eof $chan]} {
        log "finishing connection from $clientName"
        chan close $chan
    } elseif {![chan blocked $chan]} {
        # Didn't block waiting for end-of-line
        log "$clientName - $line"
        chan puts $chan $line
    }
}
# Create the server socket and enter the event-loop to wait
# for incoming connections...
socket -server connect 12345
vwait forever}
        {}
        {# Open the file and put it into Unix ASCII mode
set f [open teapot.ppm]
chan configure $f -encoding ascii -translation lf
# Get the header
if {[chan gets $f] ne "P6"} {
    error "not a raw-bits PPM"
}
# Read lines until we have got non-comment lines
# that supply us with three decimal values.
set words {}
while {[llength $words] < 3} {
    chan gets $f line
    if {[string match "#*" $line]} continue
    lappend words {*}[join [scan $line %d%d%d]]
}
# Those words supply the size of the image and its
# overall depth per channel. Assign to variables.
lassign $words xSize ySize depth
# Now switch to binary mode to pull in the data,
# one byte per channel (red,green,blue) per pixel.
chan configure $f -translation binary
set numDataBytes [expr {3 * $xSize * $ySize}]
set data [chan read $f $numDataBytes]
close $f}
        {}
        {set f [open file.txt]
set data1 [chan read $f]
chan seek $f 0
set data2 [chan read $f]
chan close $f
# $data1 eq $data2 if the file wasn't updated}
        {}
        {set f [open file.data]
# This is guaranteed to work with binary data but
# may fail with other encodings...
chan configure $f -translation binary
chan seek $f -10 end
set data [chan read $f 10]
chan close $f}
        {}
        {# Save the offset in case we need to undo the read...
set offset [tell $chan]
if {[read $chan 6] eq "foobar"} {
    gets $chan line
} else {
    set line {}
    # Undo the read...
    seek $chan $offset
}}
        {}
        {% set f [open test_A_195_B.txt wb]; chan puts -nonewline $f A\xC3B; chan close $f}
        {}
        {% set f [open test_A_195_B.txt r]
file384b6a8
% chan configure $f -encoding utf-8
% catch {chan gets $f} e d
1
% set d
-code 1 -level 0
-errorstack {INNER {invokeStk1 gets file384b6a8}}
-errorcode {POSIX EILSEQ {invalid or incomplete multibyte or wide character}}
-errorinfo {...} -errorline 1
% chan tell $f
0
% chan configure $f -translation binary
% chan gets $f
AÃB}
        {}
        {% set f [open test_A_195_B.txt r]
file35a65a0
% chan configure $f -encoding utf-8 -blocking 1
% catch {chan read $f} e d
1
% set d
-data A -code 1 -level 0
-errorstack {INNER {invokeStk1 read file35a65a0}}
-errorcode {POSIX EILSEQ {invalid or incomplete multibyte or wide character}}
-errorinfo {...} -errorline 1
% chan tell $f
1
% chan configure $f -translation binary
% chan read $f
ÃB
% chan close $f}
        {}
        {% set f [open test_A_195_B.txt r]
file35a65a0
% chan configure $f -encoding utf-8 -blocking 0
% chan read $f
A
% chan tell $f
1
% catch {chan read $f} e d
1
% set d
-code 1 -level 0
-errorstack {INNER {invokeStk1 read file384b228}}
-errorcode {POSIX EILSEQ {invalid or incomplete multibyte or wide character}}
-errorinfo {...} -errorline 1}
        {}
        {chan configure $in -translation binary
chan configure $out -translation binary
chan copy $in $out}
        {}
        {proc Cleanup {in out bytes {error {}}} {
    global total
    set total $bytes
    chan close $in
    chan close $out
    if {$error ne ""} {
        # error occurred during the copy
    }
}
set in [open $file1]
set out [socket $server $port]
chan copy $in $out -command [list Cleanup $in $out]
vwait total}
        {}
        {proc CopyMore {in out chunk bytes {error {}}} {
    global total done
    incr total $bytes
    if {($error ne "") || [chan eof $in]} {
        set done $total
        chan close $in
        chan close $out
    } else {
        chan copy $in $out -size $chunk 
            -command [list CopyMore $in $out $chunk]
    }
}
set in [open $file1]
set out [socket $server $port]
set chunk 1024
set total 0
chan copy $in $out -size $chunk 
    -command [list CopyMore $in $out $chunk]
vwait done}
        {}
        {proc Done {dir args} {
    global flows done
    chan puts "$dir is over."
    incr flows -1
    if {$flows <= 0} {
        set done 1
    }
}
set flows 2
chan copy $sok1 $sok2 -command [list Done UP]
chan copy $sok2 $sok1 -command [list Done DOWN]
vwait done}
    }}
}
