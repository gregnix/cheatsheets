title    "pdf4tcl Verschluesselung -- Cheat Sheet"
subtitle "AES-128 (Standard) und AES-256 (TIP) -- ab Fork 0.9.4.16"
sections {
    {title "Zwei Stufen" type table mono 0 content {
        {{-encversion 4}     {AES-128 (V=4 R=4) -- PDF 1.5+, default}}
        {{-encversion 5}     {AES-256 (V=5 R=6) -- PDF 2.0}}
        {{Tcllib}            {beide brauchen tcllib (md5, aes)}}
        {{SHA fuer V5}       {tcl-sha PRIMARY, openssl-pipe oder pure-Tcl-Fallback}}
        {{Reife}             {V4 stabil; V5 ab 0.9.4.16, weiter veredelt bis 0.9.4.18}}
    }}
    {title "Grundlegender Aufruf" type code content {
        {package require pdf4tcl 0.9.4-}
        {set pdf [pdf4tcl::new %AUTO% -paper a4 -orient true -userpassword geheim -ownerpassword admin]}
        {$pdf startPage}
        {$pdf setFont 12 Helvetica}
        {$pdf text "Verschluesselter Inhalt" -x 72 -y 720}
        {$pdf endPage}
        {$pdf write -file safe.pdf; $pdf destroy}
        {# Default ist -encversion 4 (AES-128)}
    }}
    {title "Optionen" type table mono 1 content {
        {{-userpassword}     {Passwort zum Oeffnen / Lesen}}
        {{-ownerpassword}    {Passwort fuer volle Rechte (Drucken, Aendern)}}
        {{-encversion}       {4 (AES-128)  oder  5 (AES-256)}}
        {{-permissions}      {Liste von print, modify, copy, annotate, ...}}
        {{Beispiel Permissions} {-permissions {print copy}  -- nur Drucken+Copy erlaubt}}
        {{Default-Perm}      {Default -permissions all (alle Rechte); Whitelist nur bei expliziter Liste}}
    }}
    {title "AES-256 (V=5)" type code content {
        {# Voraussetzung: SHA verfuegbar (tcl-sha empfohlen)}
        {package require pdf4tcl}
        {set pdf [pdf4tcl::new %AUTO% -paper a4 -orient true -encversion 5 -userpassword geheim -ownerpassword admin]}
        {# Rest wie gewohnt}
        {$pdf startPage; $pdf text "Top Secret" -x 72 -y 720; $pdf endPage}
        {$pdf write -file aes256.pdf; $pdf destroy}
    }}
    {title "SHA-Backend-Kette (V5)" type table mono 0 content {
        {{1. tcl-sha}        {C-Erweiterung, schnell, empfohlen}}
        {{2. openssl pipe}   {exec openssl dgst -sha256 -- mittlere Performance}}
        {{3. pure-Tcl}       {Fallback in pdf4tcl, langsam aber portabel}}
        {{Auswahl}           {pdf4tcl probiert in Reihenfolge, nimmt was geht}}
        {{Pruefung}          {puts $::pdf4tcl::_shaBackend  -- aktiv genutzte Implementierung (interne Var, Underscore-Prefix)}}
    }}
    {title "Permissions" type table mono 1 content {
        {{print}             {Drucken erlaubt}}
        {{modify}            {Inhalt aendern}}
        {{copy}              {Text kopieren}}
        {{annotate}          {Annotationen}}
        {{fill-forms}        {Formularfelder ausfuellen (V4+)}}
        {{accessibility}     {Screenreader (V4+)}}
        {{assemble}          {Seiten neu anordnen (V4+)}}
        {{hq-print}          {hochaufloesend drucken (V4+)}}
        {{Presets}           {all | none | readonly}  0}
    }}
    {title "Beispiel: Read-Only" type code content {
        {set pdf [pdf4tcl::new %AUTO% -paper a4 -orient true -userpassword "" -ownerpassword admin -permissions {print accessibility}]}
        {# Leeres User-Password = oeffnen ohne Passwort, aber Rechte beschraenkt}
        {$pdf startPage}
        {$pdf text "Read-only mit Druck-Erlaubnis" -x 72 -y 720}
        {$pdf endPage; $pdf write -file readonly.pdf; $pdf destroy}
    }}
    {title "Pruefen / Knacken-Schutz" type code content {
        {# Mit qpdf inspizieren (nicht durch pdf4tcl):}
        {exec qpdf --show-encryption safe.pdf}
        {# Verifizieren mit pdftotext:}
        "if {[catch {exec pdftotext -upw geheim safe.pdf -} txt]} {"
        {    puts "Decryption failed"}
        "} else {"
        {    puts $txt}
        "}"
    }}
    {title "Wahl-Hilfe" type table mono 0 content {
        {{interne Doks}      {AES-128 reicht -- breit unterstuetzt, kein Tcl-Setup-Stress}}
        {{Compliance / 2.0}  {AES-256 -- moderner Standard}}
        {{Read-Only-Verteilung} {ownerpw setzen, userpw leer + permissions begrenzen}}
        {{Kein Passwort moeglich} {-> ohne -userpassword/-ownerpassword: KEINE Verschluesselung}}
        {{PDF/A pruefen}     {AES-Verschluesselung + PDF/A schliessen sich AUS}}
    }}
    {title "Stolperfallen" type hint content {
        {NeedAppearances + Verschluesselung + signiertes PDF: NeedAppearances NIE setzen, sonst werden Signaturen ungueltig.}
        {AES-256 ohne SHA-Backend faellt auf pure-Tcl zurueck -- Performance-Einbruch (Sek statt ms). tcl-sha installieren.}
        {Permissions sind WHITELIST -- alles nicht aufgefuehrte ist VERBOTEN. Defensiv aufbauen.}
        {Empty userpassword: Doc oeffnet ohne Prompt, aber Permissions-Beschraenkungen greifen.}
        {PDF/A Compliance verbietet Encryption -- entweder PDF/A oder Encrypt, nicht beides.}
    }}
}
