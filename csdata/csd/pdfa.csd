title    "PDF/A (pdf4tcl 0.9.4.x) -- Cheat Sheet"
subtitle "PDF/A-1b, 2b, 3b -- Konformitaet, Validierung, Checkliste"
sections {
    {title "PDF/A aktivieren" type code content {
        {set pdf [::pdf4tcl::new %AUTO% -paper a4 -orient true -pdfa 1b]}
        ""
        {# ICC-Profil explizit (Beispielpfad anpassen):}
        {set pdf [::pdf4tcl::new %AUTO% -paper a4 -orient true -pdfa 2b -pdfa-icc /usr/share/color/icc/sRGB.icc]}
    }}
    {title "PDF/A Varianten" type table mono 0 content {
        {{PDF/A-1b}          {ISO 19005-1, -pdfa 1b}}
        {{PDF/A-2b}          {ISO 19005-2, -pdfa 2b  + Transparenz, Layer}}
        {{PDF/A-3b}          {ISO 19005-3, -pdfa 3b  + EmbeddedFiles}}
        {{veraPDF}           {144/144 direkt (ohne Ghostscript) ab 0.9.4.22}}
    }}
    {title "Pflichtfelder" type table mono 0 content {
        {{OutputIntent}      {sRGB ICC-Profil eingebettet (-pdfa-icc)}}
        {{XMP}               {/Type /Metadata /Subtype /XML}}
        {{pdfaid:part}       {'1' | '2' | '3'}}
        {{pdfaid:conf.}      {'B' (Basic)}}
        {{ToUnicode}         {CMap fuer alle verwendeten Fonts}}
        {{XRef Stream}       {Pflicht bei PDF/A-2b+ (ab 0.9.4.22)}}
        {{%PDF-1.7}          {Pflicht bei PDF/A-2b+ (ab 0.9.4.22)}}
    }}
    {title "Verboten in PDF/A-1b" type table mono 0 content {
        {{Transparenz}       {setAlpha < 1.0 verboten}}
        {{Encryption}        {Encryption + PDF/A schliessen sich aus}}
        {{JavaScript}        {kein JS erlaubt}}
        {{EmbeddedFiles}     {keine eingebetteten Dateien (PDF/A-2b/3b erlaubt)}}
        {{ExtGState}         {/ca /CA = 1.0 in ExtGState erlaubt}}
    }}
    {title "PDF/A-2b Zusatz" type table mono 0 content {
        {{Transparenz}       {setAlpha erlaubt (ExtGState ca/CA)}}
        {{Layer/OCG}         {addLayer/beginLayer/endLayer erlaubt}}
        {{OCG/AS}            {/AS-Array im /D-Dict (SS6.2.10)}}
        {{JPEG2000}          {JPXDecode Filter erlaubt}}
        {{XRef Stream}       {Pflicht (nicht optional)}}
        {{EmbeddedFiles}     {addEmbeddedFile erlaubt (ohne AF-Semantik von 3b)}}
    }}
    {title "PDF/A-3b Zusatz" type table mono 0 content {
        {{EmbeddedFiles}     {addEmbeddedFile erlaubt}}
        {{AF-Array}          {/AF-Array fuer eingebettete Dateien}}
        {{ZUGFeRD}           {addEmbeddedFile factur-x.xml -mimetype application/xml -afrelationship Alternative}  1}
        {{AFRelationship}    {Alternative|Data|Source|Supplement}}
    }}
    {title "Validierung" type table mono 1 content {
        {{veraPDF}           {verapdf --flavour 1b in.pdf}}
        {{GS convert}        {gs -dPDFA=2 -dBATCH -dNOPAUSE ...}}
        {{qpdf check}        {qpdf --check in.pdf}}
        {{pdfinfo}           {pdfinfo in.pdf | grep PDF}}
        {{embedded}          {pdfinfo -meta in.pdf | grep pdfaid}}
    }}
    {title "Checkliste" type list content {
        {-pdfa 1b|2b|3b beim pdf4tcl::new}
        {Nur eingebettete Fonts (CID/TTF -- Standard-14 ist KEIN PDF/A)}
        {Kein setAlpha < 1.0 bei PDF/A-1b}
        {sRGB ICC-Profil vorhanden (auto oder -pdfa-icc)}
        {ToUnicode CMap fuer alle Fonts}
        {Keine Encryption}
        {Kein JavaScript}
        {EmbeddedFiles bei PDF/A-2b/3b; ZUGFeRD braucht 3b + AFRelationship Alternative}
        {veraPDF Validierung durchfuehren}
    }}
}
