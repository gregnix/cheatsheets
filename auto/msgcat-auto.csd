# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "msgcat -- Cheat Sheet"
subtitle "Tcl message catalog"
sections {
    {title "Synopsis" type code content {
        {package require tcl 9.0
package require msgcat 1.7
::msgcat::mc src-string ?arg arg ...?
::msgcat::mcmax ?src-string src-string ...?
::msgcat::mcexists ?-exactnamespace? ?-exactlocale? src-string
.VS TIP490
::msgcat::mcpackagenamespaceget
::msgcat::mclocale ?newLocale?
.VS TIP499
::msgcat::mcpreferences ?locale preference? ...
::msgcat::mcloadedlocales subcommand
::msgcat::mcload dirname
::msgcat::mcset locale src-string ?translate-string?
::msgcat::mcmset locale src-trans-list
::msgcat::mcflset src-string ?translate-string?
::msgcat::mcflmset src-trans-list
::msgcat::mcunknown locale src-string ?arg arg ...?
::msgcat::mcpackagelocale subcommand ?locale?
::msgcat::mcpackageconfig subcommand option ?value?
::msgcat::mcforgetpackage
.VS TIP499
::msgcat::mcutil subcommand ?locale?
.VS TIP499}
    }}
    {title "See also" type list content {
        {format(n)}
        {scan(n)}
        {namespace(n)}
        {package(n)}
        {oo::class(n)}
    }}
    {title "Example" type code content {
        {namespace eval gui {
    msgcat::mcpackageconfig changecmd updateGUI
    proc updateGUI args {
        puts "New locale is '[lindex $args 0]'."
    }
}
% msgcat::mclocale fr
fr
% New locale is 'fr'.}
        {}
        {namespace eval db {
    msgcat::mcpackageconfig loadcmd loadMessages
    proc loadMessages args {
        foreach locale $args {
            if {[LocaleInDB $locale]} {
                msgcat::mcmset $locale [GetLocaleList $locale]
            }
        }
    }
}}
        {}
        {msgcat::mcpackagelocale set
msgcat::mcpackageconfig unknowncmd ""}
        {}
        {clock format [clock seconds] -format %A -locale fr}
        {}
        {msgcat::mcpackagelocale set $locale
return [lindex [msgcat::mc DAYS_OF_WEEK_FULL] $day]
### Returns "mercredi"}
        {}
        {proc ::tcl::clock::LocalizeFormat { locale format } {
    set key FORMAT_$format
    if { [::msgcat::mcexists -exactlocale -exactnamespace $key] } {
        return [mc $key]
    }
    #...expensive computation of format clipped...
    mcset $locale $key $format
    return $format
}}
    }}
}
