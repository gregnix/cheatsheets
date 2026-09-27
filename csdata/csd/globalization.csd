title    "Tcl Globalization -- Cheat Sheet"
subtitle "msgcat, mc-Befehl, Locale, IDNA, Unicode-i18n"
sections {
    {title "Drei Ebenen" type table mono 0 content {
        {{Encoding}          {Bytes <-> Unicode (siehe encoding.csd)}}
        {{i18n}              {Unicode-Strings, locale-aware string-Befehle}}
        {{l10n (msgcat)}     {Uebersetzte Texte fuer UI-Strings}}
        {{IDNA}              {Internationalized Domain Names (Punycode)}}
    }}
    {title "msgcat -- Setup" type code content {
        {package require msgcat}
        {namespace import msgcat::mc}
        {# Locale setzen (oder per Umgebung uebernehmen)}
        {msgcat::mclocale en_US}
        {puts [msgcat::mclocale]}
        {# Faellt automatisch zurueck: de_DE.utf8 -> de_DE -> de -> Default}
        {msgcat::mcpreferences   ;# Liste der Fallbacks}
    }}
    {title "Translation-Files (.msg)" type code content {
        {# Datei: ./msgs/de.msg  -- nur mcset-Aufrufe, KEIN namespace eval noetig}
        {msgcat::mcset de "Hello"   "Hallo"}
        {msgcat::mcset de "Save"    "Speichern"}
        {msgcat::mcset de "Cancel"  "Abbrechen"}
        {# Optional: Plural-Hilfen oder Bedingungen kommen ans Ende der Datei.}
        {msgcat::mcset de "Welcome %s!"  "Willkommen %s!"}
        {# Im Code:}
        {msgcat::mcload [file join [file dirname [info script]] msgs]}
        {puts [mc "Hello"]}
    }}
    {title "mc-Befehl" type table mono 1 content {
        {{mc KEY}            {einfache Uebersetzung}}
        {{mc FORMAT ARG ...} {format-aehnliche Substitution: mc "Hi %s" $name}}
        {{mcset LOCALE K V}  {Eintrag programmatisch setzen}}
        {{mcunknown}         {Callback wenn Key fehlt -- Default: gibt Key zurueck}}
        {{mcmax}             {laengster uebersetzter String -- fuer Layout}}
    }}
    {title "Locale-Erkennung" type code content {
        {# ENV-Variable -- Default-Quelle}
        {set ::env(LANG)           ;# z.B. de_DE.UTF-8}
        {set ::env(LC_MESSAGES)    ;# spezifischer fuer UI}
        {# msgcat liest beim Init automatisch}
        {msgcat::mclocale}
        {# Manuell setzen (z.B. Benutzer-Wahl):}
        {msgcat::mclocale fr_FR}
        {msgcat::mcload msgs       ;# laedt fr.msg / fr_FR.msg}
    }}
    {title "Plurale (mcn)" type code content {
        {# msgcat hat KEINE eingebaute Plural-Regel}
        {# Workaround: pro Form eigener Key}
        {msgcat::mcset de "FILES_0" "Keine Dateien"}
        {msgcat::mcset de "FILES_1" "1 Datei"}
        {msgcat::mcset de "FILES_N" "%d Dateien"}
        "proc mcPlural {n} {"
        {    if {$n == 0} { return [mc FILES_0] }}
        {    if {$n == 1} { return [mc FILES_1] }}
        {    return [format [mc FILES_N] $n]}
        "}"
    }}
    {title "Locale-aware string-Befehle" type table mono 0 content {
        {{string toupper / tolower} {Unicode-korrekt -- aber nicht locale-spezifisch}}
        {{string compare}    {Code-Point-Vergleich, nicht locale-collation}}
        {{Workaround Sortieren} {externe Lib (uniconv, ICU) oder eigene Reihenfolge}}
        {{Tcl 9 ICU}         {::tcl::unsupported::icu  -- nicht tcl::unicode normalize}}
        {{Achtung}            {strcoll / strxfrm gibts in Tcl-Core nicht}}
    }}
    {title "Datum/Zeit-Lokalisierung" type code content {
        {# clock format akzeptiert -locale}
        {clock format [clock seconds] -locale de_DE -format "%A, %d. %B %Y"}
        {# Result: "Sonntag, 26. April 2026"}
        {clock format [clock seconds] -locale en_US -format "%A, %B %d, %Y"}
        {# Result: "Sunday, April 26, 2026"}
        {# Verfuegbare Locales: locale -a (System) + tcl_library/msgs/}
    }}
    {title "IDNA -- Internationalized Domains" type code content {
        {package require idna   ;# tcllib}
        {# Unicode -> ASCII (Punycode); Input MUSS Nicht-ASCII enthalten!}
        {idna::toAscii "münchen.de"    ;# -> "xn--mnchen-3ya.de"   (muenchen.de waere unveraendert!)}
        {idna::toUnicode "xn--mnchen-3ya.de"   ;# -> "münchen.de"}
        {# Wichtig: HTTP-Library akzeptiert UTF-8-URL nicht direkt}
        {http::geturl [idna::toAscii $rawUrl]}
    }}
    {title "Unicode-Normalization (NFC)" type code content {
        {# Tcl-Core hat NFC nur indirekt -- via encoding}
        {# Empfehlung: ICU oder unicode-tcllib}
        {# Oder Punycode/HTML-Entities pruefen mit regsub:}
        {set s "café"   ;# kann e+combining oder e-precomposed sein}
        {string length $s   ;# 4 oder 5 je nach Form -- Vorsicht}
        {# Tcl 9: ::tcl::unsupported::icu  (kein tcl::unicode normalize)}
    }}
    {title "Stolperfallen" type hint content {
        {msgcat-Fallback: de_DE -> de -> Root. Wenn de_DE leer, wird de probiert. Default-Locale "" gibt KEY zurueck.}
        {string toupper auf Tuerkisch: I -> i NICHT istanbul-i (i mit/ohne Punkt). Tcl ignoriert TR-Sonderregeln.}
        {Vergleich von Strings unterschiedlicher Normalization-Form: "café" != "café" obwohl visuell gleich.}
        {-locale in clock format braucht passende msg-Datei -- ohne kommt englischer Default.}
        {IDNA-Ausgabe mit "xn--" muss VOR jedem DNS-Aufruf passieren -- viele Libs koennen UTF-8-Domains nicht.}
    }}
}
