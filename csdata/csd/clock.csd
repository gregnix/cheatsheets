title    "Tcl clock -- Cheat Sheet"
subtitle "Zeitstempel, format, scan, Zeitzonen, Differenzen"
sections {
    {title "Grundbefehle" type table mono 1 content {
        {{seconds}           {clock seconds  -- Unix-Epoch (Sekunden)}}
        {{milliseconds}      {clock milliseconds  -- Tcl 8.5+}}
        {{microseconds}      {clock microseconds  -- Tcl 8.5+}}
        {{format}            {clock format $secs ?-format ...?}}
        {{scan}              {clock scan $string ?-format ...?}}
        {{add}               {clock add $secs N unit ?-timezone ...?}}
    }}
    {title "format -- Ausgabe" type code content {
        {set t [clock seconds]}
        {clock format $t                          ;# Lokal-Default}
        {clock format $t -format "%Y-%m-%d %H:%M:%S"}
        {clock format $t -format "%A, %d. %B %Y" -locale de_DE}
        {clock format $t -gmt 1                   ;# UTC}
        {clock format $t -timezone :Europe/Berlin}
    }}
    {title "Format-Codes (haeufig)" type table mono 1 content {
        {{%Y}                {Jahr 4-stellig (2026)}}
        {{%y}                {Jahr 2-stellig (26)}}
        {{%m}                {Monat 01..12}}
        {{%B / %b}           {Monatsname lang / kurz}}
        {{%d}                {Tag 01..31}}
        {{%A / %a}           {Wochentag lang / kurz}}
        {{%H / %M / %S}      {Stunde 00..23 / Minute / Sekunde}}
        {{%I / %p}           {Stunde 12 / AM-PM}}
        {{%j}                {Tag des Jahres 001..366}}
        {{%U %W %V}          {Wochennr: %U Sunday-start (US), %W Monday-start (NICHT ISO!), %V ISO 8601}}
        {{%s}                {Unix-Sekunden}}
        {{%z / %Z}           {TZ-Offset / TZ-Name}}
    }}
    {title "scan -- Parsen" type code content {
        {clock scan "2026-04-26"}
        {clock scan "2026-04-26 14:30" -format "%Y-%m-%d %H:%M"}
        {clock scan "April 26, 2026" -format "%B %d, %Y" -locale en_US}
        {clock scan "now"}
        {clock scan "next monday"}
        {clock scan "tomorrow 14:00"}
        {clock scan "+ 7 days"}
    }}
    {title "Arithmetik mit clock add" type code content {
        {set now [clock seconds]}
        {set later [clock add $now 7 days]}
        {clock add $now 1 month}
        {clock add $now 2 weeks 3 days}
        {clock add $now -1 year}
        {# Einheiten: seconds minutes hours days weeks months years}
    }}
    {title "Differenzen / Vergleich" type code content {
        {set t1 [clock seconds]}
        {after 1500}
        {set t2 [clock seconds]}
        {set diff [expr {$t2 - $t1}]   ;# in Sekunden}
        {# Millisekunden-Genauigkeit:}
        {set m1 [clock milliseconds]; sleep_or_work}
        {set m2 [clock milliseconds]}
        {puts "[expr {$m2 - $m1}] ms"}
    }}
    {title "Zeitzonen" type table mono 1 content {
        {{System lokal}      {clock format $t  -- ohne -timezone}}
        {{UTC}               {clock format $t -gmt 1}}
        {{IANA-TZ}           {-timezone :Europe/Berlin}}
        {{Offset-TZ}         {-timezone +0200}}
        {{liste}             {clock format 0 -timezone X (Fehler -> Hinweise pruefen)}}
    }}
    {title "Locale + i18n" type code content {
        {clock format $t -locale de_DE -format "%A, %d. %B %Y"}
        {# -> "Sonntag, 26. April 2026"}
        {clock format $t -locale en_US -format "%A, %B %d, %Y"}
        {# -> "Sunday, April 26, 2026"}
        {# Verfuegbare Locales: systemabhaengig (locale -a)}
    }}
    {title "Beispiele" type code content {
        {# ISO-8601 fuer Logs}
        {clock format [clock seconds] -format "%Y-%m-%dT%H:%M:%S%z"}
        {# Datei-Mtime}
        {file mtime myfile.txt}
        {clock format [file mtime myfile.txt] -format "%Y-%m-%d %H:%M"}
        {# Sleep mit ms-Praezision}
        {set deadline [expr {[clock milliseconds] + 500}]}
        {while {[clock milliseconds] < $deadline} { after 10 }}
    }}
    {title "Stolperfallen" type hint content {
        {clock seconds vs. clock milliseconds: NICHT mischen -- 1000-fach unterschiedliche Skala.}
        {clock format ohne -format gibt Lokal-Default zurueck (fuer Logs immer ISO-Format setzen).}
        {scan ohne -format ist heuristisch -- Tcl raet, oft falsch bei "DD.MM.YYYY" vs "MM/DD/YYYY".}
        {Sommerzeitwechsel: clock add 1 day kann 23h oder 25h sein (DST). Mit -timezone arbeiten.}
        {Locale-Daten brauchen msgcat-Pfad oder System-tcl_library/msgs -- nicht ueberall installiert.}
    }}
}
