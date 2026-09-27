title    "PDF Internals -- Cheat Sheet"
subtitle "Objektstruktur, Font/CMap, XRef, Streams, Encryption, XMP"
sections {
    {title "PDF Objektstruktur" type code content {
        {%PDF-1.7}
        {1 0 obj  << /Type /Catalog /Pages 2 0 R >>  endobj}
        {2 0 obj  << /Type /Pages /Kids [3 0 R] /Count 1 >>  endobj}
        {3 0 obj  << /Type /Page /Parent 2 0 R ...>>  endobj}
        {4 0 obj  << /Length 44 >>}
        {stream}
        {BT /F1 12 Tf 50 800 Td (Hallo) Tj ET}
        {endstream  endobj}
        {xref  trailer  startxref  %%EOF}
    }}
    {title "Stream Filter" type table mono 0 content {
        {{FlateDecode}       {zlib/deflate Kompression (Standard)}}
        {{DCTDecode}         {JPEG Bilder}}
        {{CCITTFax}          {Fax/TIFF 1-bit}}
        {{JPXDecode}         {JPEG2000 (PDF/A-2b+)}}
        {{ASCII85}           {ASCII-Kodierung}}
        {{Length}            {immer exakt -- off by one -> kaputt}}
        {{Newline}           {\r\n vor endstream (PDF/A-Pflicht)}}
    }}
    {title "Font Struktur" type table mono 0 content {
        {{Type1}             {Standard 14: Helvetica Times Courier Symbol}}
        {{TrueType}          {/Type /Font /Subtype /TrueType}}
        {{CIDFont}           {fuer Unicode/CJK -- Type0 Wrapper}}
        {{Encoding}          {WinAnsiEncoding / MacRomanEncoding}}
        {{ToUnicode}         {CMap Stream -- Pflicht fuer Suche/Copy}}
        {{Widths}            {Array der Zeichenbreiten (1/1000 em)}}
    }}
    {title "XRef Tabelle vs XRef Stream" type table mono 0 content {
        {{Tabelle}           {xref\n 0 N\n 0000000000 65535 f\n}  1}
        {{Stream}            {<</Type/XRef /W [1 4 2] /Index ...>>}  1}
        {{PDF/A-2b+}         {XRef Stream Pflicht (pdf4tcl ab 0.9.4.22)}}
        {{Offset}            {startxref = Byte-Offset XRef vom Dateistart}}
    }}
    {title "Encryption (pdf4tcl)" type table mono 0 content {
        {{AES-128}           {V=4/R=4 -- pdf4tcl-Default}}
        {{AES-256}           {V=5/R=6 -- pdf4tcl 0.9.4.16+ (PDF 2.0)}}
        {{Kein RC4}          {pdf4tcl unterstuetzt NUR AES (V=4/V=5)}}
        {{Schluessel}        {UserPassword / OwnerPassword}}
        {{Strings}           {/T /DA /V in Formularen werden verschl.}}
        {{Kein PDF/A}        {Encryption + PDF/A schliessen sich aus}}
    }}
    {title "XMP Metadata (PDF/A Pflicht)" type table mono 0 content {
        {{Stream}            {/Type /Metadata /Subtype /XML}}
        {{Namespaces}        {dc: xmp: pdf: pdfaid: xmpMM:}}
        {{pdfaid}            {/pdfaid:part '1'|'2'|'3' + conformance 'B'}}
        {{Producer}          {xmp:CreatorTool + pdf:Producer}}
        {{Dates}             {xmp:CreateDate / xmp:ModifyDate (ISO 8601)}}
    }}
    {title "PDF/A Pflichtfelder" type table mono 0 content {
        {{OutputIntent}      {sRGB ICC-Profil eingebettet}}
        {{XMP}               {pdfaid:part + pdfaid:conformance}}
        {{ToUnicode}         {fuer alle verwendeten Fonts}}
        {{Kein ExtGS}        {keine Transparenz bei PDF/A-1b}}
        {{Kein JS}           {kein JavaScript}}
        {{Validierung}       {veraPDF: https://verapdf.org}}
    }}
    {title "Annotation Typen (pdf4tcl 0.9.4.23+)" type table mono 1 content {
        {{Note}              {addAnnotNote x y w h -content text}}
        {{FreeText}          {addAnnotFreeText x y w h text}}
        {{Highlight}         {addAnnotHighlight x y w h}}
        {{StrikeOut}         {addAnnotStrikeOut x y w h}}
        {{Underline}         {addAnnotUnderline x y w h}}
        {{Line}              {addAnnotLine x1 y1 x2 y2}}
        {{Stamp}             {addAnnotStamp x y w h -name Draft -content text}}
    }}
    {title "AcroForm (Formularfelder)" type table mono 1 content {
        {{text}              {addForm text x y w h -id id -init "v"}}
        {{checkbutton}       {addForm checkbutton x y w h -id id}}
        {{radiobutton}       {addForm radiobutton x y w h -group g -value v}}
        {{combobox}          {addForm combobox x y w h -options {a b c}}}
        {{listbox}           {addForm listbox x y w h -options {a b}}}
        {{pushbutton}        {addForm pushbutton x y w h -caption OK}}
        {{Export}            {pdf4tcl::exportForms infile.pdf out.fdf -format fdf}}
    }}
}
