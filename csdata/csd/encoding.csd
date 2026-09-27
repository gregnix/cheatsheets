title    "Tcl encoding -- Cheat Sheet"
subtitle "fconfigure, encoding-Befehl, TIP 656 Profile (Tcl 9)"
sections {
    {title "Goldene Regel" type hint content {
        {IMMER explizites Encoding setzen. System-Default ist plattformabhaengig und unvorhersehbar.}
        {fconfigure $f -encoding utf-8  -- nicht weglassen.}
    }}
    {title "Channel-Encoding" type code content {
        {set f [open data.txt r]}
        {fconfigure $f -encoding utf-8}
        {set text [read $f]}
        {close $f}
        {# Schreiben analog mit -encoding utf-8}
        {# Kurzform: chan configure $f -encoding utf-8}
    }}
    {title "Binaer-Modus" type table mono 1 content {
        {{Aufruf}            {fconfigure $f -translation binary}}
        {{Effekt}            {KEINE Encoding-Konvertierung, KEINE Newline-Konvertierung}}
        {{Lesen}             {set bytes [read $f]  ;# Byte-Array}}
        {{Standalone-Open}   {open $path rb  -- aequivalent}}
    }}
    {title "Translation-Modi" type table mono 0 content {
        {{auto}              {Default -- erkennt CRLF/LF heuristisch}}
        {{lf}                {Unix-Style: LF}}
        {{crlf}              {Windows-Style: CRLF}}
        {{cr}                {Old Mac-Style: CR}}
        {{binary}            {keine Konvertierung}}
    }}
    {title "encoding-Befehl" type table mono 1 content {
        {{convertfrom}       {encoding convertfrom utf-8 $bytes -> string}  1}
        {{convertto}         {encoding convertto utf-8 $string -> bytes}  1}
        {{names}             {encoding names -- alle verfuegbaren}  1}
        {{system}            {encoding system  -- aktuelles System-Encoding}  1}
        {{system NEW}        {encoding system iso8859-1  ;# global setzen}  1}
        {{dirs}              {encoding dirs ?DIRLIST?  -- Suchpfade fuer .enc}  1}
    }}
    {title "TIP 656 Encoding-Profile (Tcl 9)" type table mono 0 content {
        {{strict}            {Default Tcl 9 -- Fehler bei ungueltigen Bytes}}
        {{replace}           {Bad Bytes -> Replacement Char (U+FFFD)}}
        {{tcl8}              {8.6-Verhalten -- silently passthrough (kein Fehler)}}
    }}
    {title "Profile -- Aufruf (Tcl 9)" type code content {
        {# Channel-spezifisch}
        {fconfigure $f -encoding utf-8 -profile replace}
        {# Pro convertfrom/to}
        {encoding convertfrom -profile tcl8 utf-8 $bytes}
        {encoding convertto   -profile strict utf-8 $string}
        {# Global (fuer alle neuen Channels)}
        {# (kein global-Profile -- pro Channel/Aufruf setzen)}
    }}
    {title "Wichtige Encodings" type table mono 1 content {
        {{utf-8}             {Standard fuer Web/Linux/macOS}}
        {{iso8859-1}         {Latin-1, alte Westeuropa-Daten}}
        {{cp1252}            {Windows-Westeuropa (Default unter de-DE-Win)}}
        {{cp850}             {DOS-Konsole}}
        {{utf-16le}          {Windows-Wide-API}}
        {{ascii}             {nur 0..127, sicherste Untermenge}}
        {{Kein binary}       {Tcl 9: encoding binary unbekannt -- Bytes via -translation binary}}
    }}
    {title "Beispiel: Datei mit Profil-Replace lesen" type code content {
        {set f [open kaputt.txt r]}
        {fconfigure $f -encoding utf-8 -profile replace}
        {set data [read $f]; close $f}
        {# Bad Bytes erscheinen als U+FFFD, kein Crash}
    }}
    {title "Tcl interne Repraesentation" type table mono 0 content {
        {{Tcl 8.6}           {Tcl_UniChar 16 Bit; Non-BMP als Surrogatpaar}}
        {{Tcl 9}             {Tcl_UniChar 32 Bit; volles Codepoint-Modell}}
        {{string length}     {8.6 zaehlt UniChar-Einheiten (Non-BMP = 2); 9 zaehlt Codepoints}}
        {{Obj-Rep}           {Tcl_Obj kann mehrere interne Reps haben -- nicht nur ein Encoding}}
    }}
    {title "Stolperfallen" type hint content {
        {Tcl 9 strict-Profil bricht Code der frueher mit Mojibake gelebt hat -- mit -profile tcl8 schrittweise migrieren.}
        {-translation binary IMPLIZIERT iso8859-1 als Encoding -- nicht zusaetzlich -encoding setzen.}
        {string length zaehlt Tcl_UniChar: 8.6 = 16 Bit (Surrogate), 9 = 32-Bit-Codepoints.}
        {fconfigure NACH puts wirkt nicht rueckwirkend auf bereits gepuffertes -- erst konfigurieren, dann schreiben.}
        {encoding system aendert das System-Encoding GLOBAL -- nur in Init-Phase setzen.}
    }}
}
