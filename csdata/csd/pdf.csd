title    "PDF Grundlagen -- Cheat Sheet"
subtitle "Koordinaten, Einheiten, Papierformate, PDF-Struktur"
sections {
    {title "Einheiten" type table mono 0 content {
        {{1 pt (Point)}      {= 1/72 Inch = 0.353 mm}}
        {{1 mm}              {= 2.835 pt}}
        {{1 cm}              {= 28.35 pt}}
        {{1 Inch}            {= 72 pt}}
        {{Umrechnung}        {mm -> pt:  val * 72.0 / 25.4}  1}
    }}
    {title "Papiergroessen (in pt)" type table mono 0 content {
        {{a4}                {595 x 842   |  a3: 842 x 1191}}
        {{a5}                {420 x 595   |  a6: 298 x 420}}
        {{b4}                {709 x 1001  |  b5: 499 x 709}}
        {{c4}                {649 x 918   |  c5: 459 x 649}}
        {{letter}            {612 x 792   |  legal: 612 x 1008}}
        {{2a0}               {3370 x 4768 |  4a0: 4768 x 6741}}
    }}
    {title "Koordinatensystem" type table mono 0 content {
        {{orient true}       {(0,0) oben-links, y nach unten (Tk)}}
        {{orient false}      {(0,0) unten-links, y nach oben (PDF)}}
        {{Empfehlung}        {-orient true immer explizit setzen}}
        {{Baseline}          {text -y = Baseline, nicht Oberkante}}
        {{}                  {Ascender ~ 0.75 * fontSize}}
    }}
    {title "PDF-Operatoren" type table mono 1 content {
        {{m / l / c}         {moveto lineto curveto}}
        {{S / s}             {stroke offen / geschlossen}}
        {{f / B}             {fill / fill+stroke}}
        {{q / Q}             {gsave / grestore}}
        {{cm}                {concat matrix (Transform)}}
        {{BT / ET}           {Textblock begin / end}}
        {{Tm}                {Textmatrix setzen}}
        {{Tj / TJ}           {Text ausgeben}}
        {{rg / RG}           {fill / stroke color (RGB)}}
        {{w / d}             {Linienbreite / Dash-Pattern}}
        {{J / j}             {Linienende / Verbindung}}
    }}
    {title "PDF-Struktur" type table mono 0 content {
        {{Header}            {%PDF-x.x  (erste Zeile)}}
        {{Objekte}           {N 0 obj ... endobj}}
        {{Streams}           {<< /Length N >> stream...endstream}}
        {{XRef}              {xref-Tabelle oder XRef-Stream}}
        {{Trailer}           {trailer << /Root /Info /Size >>}}
        {{startxref}         {Offset der XRef-Tabelle}}
        {{EOF}               {%%EOF (letzte Zeile)}}
    }}
    {title "PDF/A (pdf4tcl)" type table mono 0 content {
        {{PDF/A-1b}          {-pdfa 1b: Basis, keine Transparenz}}
        {{PDF/A-2b}          {-pdfa 2b: + Transparenz, Layer}}
        {{PDF/A-3b}          {-pdfa 3b: + Embedded Files (ZUGFeRD)}}
        {{Validierung}       {veraPDF: https://verapdf.org}}
    }}
    {title "Farbmodelle" type table mono 1 content {
        {{DeviceRGB}         {rg/RG: r g b  (0.0-1.0)}}
        {{DeviceGray}        {g/G: gray (0.0-1.0)}}
        {{DeviceCMYK}        {k/K: c m y k}}
        {{Schwarz}           {0 0 0 rg  oder  0 g}}
        {{Weiss}             {1 1 1 rg  oder  1 g}}
    }}
    {title "PDF Debugging" type table mono 1 content {
        {{qpdf --check}      {Struktur pruefen}}
        {{qpdf --json}       {Alle Objekte als JSON}}
        {{pdfinfo}           {Metadaten, Seitenzahl, Version}}
        {{pdftotext}         {Text-Extraktion testen}}
        {{veraPDF}           {PDF/A-Validierung}}
        {{Ghostscript}       {gs -dNOPAUSE -sDEVICE=nullpage}}
    }}
    {title "Haeufige PDF-Fehler" type table mono 0 content {
        {{off-by-one}        {/Length falsch -> korrupt}}
        {{fehlendes EOL}     {\r\n vor endstream noetig (PDF/A)}}
        {{XRef-Offset}       {startxref falsch -> nicht lesbar}}
        {{Font missing}      {/BaseFont nicht eingebettet}}
        {{Encoding}          {WinAnsi vs UTF-8 Mischung}}
        {{Transparenz}       {setAlpha < 1.0 verboten in PDF/A-1b}}
    }}
    {title "Koordinaten-Formeln" type table mono 1 content {
        {{mm -> pt}          {pt = mm * 72.0 / 25.4}}
        {{pt -> mm}          {mm = pt * 25.4 / 72.0}}
        {{Zentrierung}       {x = (pageW - textW) / 2.0}}
        {{Texthoehe}         {y += fontSize * lineSpacing}}
        {{Druckrand}         {lassign [$pdf getDrawableArea] w h}}
        {{Box-Mitte}         {cx = x + w/2.0  cy = y + h/2.0}}
    }}
    {title "Externe Tools (Linux)" type table mono 1 content {
        {{pdftocairo}        {pdftocairo -png -r 150 in.pdf out}}
        {{pdftk}             {pdftk in.pdf burst / cat / compress}}
        {{qpdf merge}        {qpdf --empty --pages a.pdf b.pdf -- out.pdf}}
        {{gs pdf/a}          {gs -dPDFA=2 -dBATCH ... in.pdf}}
        {{ocrmypdf}          {ocrmypdf -l deu in.pdf out.pdf}}
    }}
}
