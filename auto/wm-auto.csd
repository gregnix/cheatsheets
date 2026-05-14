# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "wm -- Cheat Sheet"
subtitle "Communicate with window manager"
sections {
    {title "Synopsis" type code content {
        {wm option window ?args?}
    }}
    {title "Subcommands (1/2)" type table mono 1 content {
        {{iconbitmap} {wm iconbitmap window ?-default? ?image?}}
        {{aspect} {wm aspect window ?minNumer minDenom maxNumer maxDenom?}}
        {{attributes} {wm attributes}}
        {{attributes} {wm attributes}}
        {{attributes} {wm attributes window ?option value option value...?}}
        {{client} {wm client window ?name?}}
        {{colormapwindows} {wm colormapwindows window ?windowList?}}
        {{command} {wm command window ?value?}}
        {{deiconify} {wm deiconify window}}
        {{focusmodel} {wm focusmodel window ?active|passive?}}
        {{forget} {wm forget window}}
        {{frame} {wm frame window}}
        {{geometry} {wm geometry window ?newGeometry?}}
        {{grid} {wm grid window ?baseWidth baseHeight widthInc heightInc?}}
        {{group} {wm group window ?pathName?}}
        {{iconbadge} {wm iconbadge window badge}}
        {{iconbitmap} {wm iconbitmap window ?bitmap?}}
        {{iconify} {wm iconify window}}
        {{iconmask} {wm iconmask window ?bitmap?}}
        {{iconname} {wm iconname window ?newName?}}
        {{iconphoto} {wm iconphoto window ?-default? image1 ?image2 ...?}}
        {{iconposition} {wm iconposition window ?x y?}}
        {{iconwindow} {wm iconwindow window ?pathName?}}
        {{manage} {wm manage widget}}
        {{maxsize} {wm maxsize window ?width height?}}
    }}
    {title "Subcommands (2/2)" type table mono 1 content {
        {{minsize} {wm minsize window ?width height?}}
        {{overrideredirect} {wm overrideredirect window ?boolean?}}
        {{positionfrom} {wm positionfrom window ?who?}}
        {{protocol} {wm protocol window ?name? ?command?}}
        {{resizable} {wm resizable window ?width height?}}
        {{sizefrom} {wm sizefrom window ?who?}}
        {{stackorder} {wm stackorder window ?isabove|isbelow window?}}
        {{state} {wm state window ?newstate?}}
        {{title} {wm title window ?string?}}
        {{transient} {wm transient window ?container?}}
        {{withdraw} {wm withdraw window}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (62x in dieser Page)}
        {.optarg -- Optional Argument (22x in dieser Page)}
    }}
    {title "See also" type list content {
        {toplevel(n)}
        {winfo(n)}
    }}
    {title "Example" type code content {
        {toplevel .fixed
wm title     .fixed "Fixed-size Window"
wm resizable .fixed 0 0}
        {}
        {# Create and arrange the dialog contents.
toplevel .msg
label  .msg.l  -text "This is a very simple dialog demo."
button .msg.ok -text OK -default active -command {destroy .msg}
pack .msg.ok -side bottom -fill x
pack .msg.l  -expand 1    -fill both
# Now set the widget up as a centred dialog.
# But first, we need the geometry managers to finish setting
# up the interior of the dialog, for which we need to run the
# event loop with the widget hidden completely...
wm withdraw .msg
update
set x [expr {([winfo screenwidth .] - [winfo width .msg]) / 2}]
set y [expr {([winfo screenheight .] - [winfo height .msg]) / 2}]
wm geometry  .msg +$x+$y
wm transient .msg .
wm title     .msg "Dialog demo"
wm deiconify .msg}
    }}
}
