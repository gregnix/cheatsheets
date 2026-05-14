# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "cookiejar -- Cheat Sheet"
subtitle "Implementation of the Tcl http package cookie jar protocol"
sections {
    {title "Synopsis" type code content {
        {package require cookiejar ?0.1?
::http::cookiejar configure ?optionName? ?optionValue?
::http::cookiejar create name ?filename?
::http::cookiejar new ?filename?
cookiejar destroy
cookiejar forceLoadDomainData
cookiejar getCookies protocol host path
cookiejar storeCookie options
cookiejar lookup ?host? ?key?}
    }}
    {title "Subcommands" type table mono 1 content {
        {{delete} {delete}}
        {{session} {session}}
        {{set} {set}}
        {{cookiejar} {cookiejar destroy}}
        {{cookiejar} {cookiejar forceLoadDomainData}}
        {{cookiejar} {cookiejar getCookies protocol host path}}
        {{cookiejar} {cookiejar policyAllow operation domain path}}
        {{cookiejar} {cookiejar storeCookie options}}
        {{cookiejar} {cookiejar lookup ?host? ?key?}}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.arg -- Mandatory Argument (italic) (13x in dieser Page)}
        {.optarg -- Optional Argument (2x in dieser Page)}
    }}
    {title "See also" type list content {
        {http(n)}
        {oo::class(n)}
        {sqlite3(n)}
    }}
    {title "Example" type code content {
        {package require http
package require cookiejar
set cookiedb [file join [file home] cookiejar]
http::config -cookiejar [http::cookiejar new $cookiedb]
# No further explicit steps are required to use cookies
set tok [http::geturl http://core.tcl-lang.org/]}
        {}
        {package require http
package require cookiejar
oo::class create MyCookieJar {
    superclass http::cookiejar
    method policyAllow {operation domain path} {
        return [expr {$domain eq "my.example.com"}]
    }
}
set cookiedb [file join [file home] cookiejar]
http::configure -cookiejar [MyCookieJar new $cookiedb]
# No further explicit steps are required to use cookies
set tok [http::geturl http://core.tcl-lang.org/]}
    }}
}
