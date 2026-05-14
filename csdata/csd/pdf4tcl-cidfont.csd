title    "pdf4tcl CID-Fonts -- Cheat Sheet"
subtitle "Unicode-Schriften jenseits von 256 Zeichen (createFontSpecCID, ab 0.9.4.5)"
sections {
    {title "Wann CID-Font?" type table mono 0 content {
        {{Latin-1 (DE/FR/ES)} {createFont reicht (WinAnsi, U+0000..U+00FF)}}
        {{Polnisch / Tschechisch} {createFontSpecCID  (Latin Extended)}}
        {{Griechisch / Kyrillisch} {createFontSpecCID}}
        {{Math-Symbole}      {createFontSpecCID}}
        {{Pfeile / Bullets}  {createFontSpecCID}}
        {{CJK / Arabisch}    {createFontSpecCID + Font mit den Glyphen}}
    }}
    {title "Modell-Vergleich" type table mono 0 content {
        {{createFont}        {WinAnsi, 256 Zeichen, kompakt, schnell}}
        {{createFontSpecCID} {Direkt Unicode -> GlyphID, beliebig viele}}
        {{Datei-Groesse}     {CID etwas groesser (Subset embed)}}
        {{Mischung}          {beide gleichzeitig im selben Doc OK}}
    }}
    {title "Setup -- Workflow" type code content {
        {package require pdf4tcl 0.9.4-}
        {# 1. Base-Font REGISTRIEREN (mit Disk-Pfad: loadBaseTrueTypeFont)}
        {pdf4tcl::loadBaseTrueTypeFont DejaVuBase /usr/share/fonts/truetype/dejavu/DejaVuSans.ttf}
        {# Variante: createBaseTrueTypeFont NAME TTF_DATEN (Bytes statt Pfad)}
        {# 2. CID-Spec ERZEUGEN (logischer Name fuer setFont)}
        {pdf4tcl::createFontSpecCID DejaVuBase cidSans}
        {# 3. SETFONT mit dem Spec-Namen}
        {set pdf [pdf4tcl::new %AUTO% -paper a4 -orient true]}
        {$pdf setFont 11 cidSans}
        {$pdf text "Ä α € → ✓" -x 50 -y 700}
        {$pdf write -file out.pdf; $pdf destroy}
    }}
    {title "Mehrere Stile" type code content {
        {pdf4tcl::loadBaseTrueTypeFont DejaVuBase     /path/DejaVuSans.ttf}
        {pdf4tcl::loadBaseTrueTypeFont DejaVuBaseBold /path/DejaVuSans-Bold.ttf}
        {pdf4tcl::createFontSpecCID DejaVuBase     cidRegular}
        {pdf4tcl::createFontSpecCID DejaVuBaseBold cidBold}
        {$pdf setFont 11 cidRegular}
        {$pdf text "Normal"   -x 50 -y 700}
        {$pdf setFont 11 cidBold}
        {$pdf text "Fett"     -x 50 -y 680}
    }}
    {title "Befehlsreferenz" type table mono 1 content {
        {{loadBaseTrueTypeFont} {NAME PFAD  -- lädt TTF von Disk (häufiger Fall)}}
        {{createBaseTrueTypeFont} {NAME TTF_DATEN  -- registriert TTF aus Bytes (z.B. aus Starkit)}}
        {{createFontSpecCID}  {BASE SPEC  -- erzeugt logischen Font-Namen}}
        {{setFont}            {SIZE SPEC  -- aktiviert auf Seite}}
        {{getFontMetric}      {$pdf getFontMetric ascend  -- benötigt aktiven Font (setFont vorher); KEIN -spec!}}
        {{Achtung}            {ERST loadBaseTrueTypeFont, DANN createFontSpecCID}}
    }}
    {title "Subsetting -- Auto" type table mono 0 content {
        {{Was}               {pdf4tcl bettet nur die wirklich genutzten Glyphen ein}}
        {{Effekt}            {DejaVu (700 KB) -> ca. 80 KB im PDF bei normalem Text}}
        {{Erfasst}           {alle Codepoints die mit CID-Spec geschrieben wurden}}
        {{Cache}             {pro pdf4tcl::new -- frischer Subset-Set}}
    }}
    {title "Beispiel: Mehrsprachiger Header" type code content {
        {pdf4tcl::loadBaseTrueTypeFont DV /path/DejaVuSans.ttf}
        {pdf4tcl::createFontSpecCID DV cidSans}
        {set pdf [pdf4tcl::new %AUTO% -paper a4 -orient true]}
        {$pdf startPage}
        {$pdf setFont 12 cidSans}
        "foreach {y txt} {"
        {    700 "Deutsch: ÄÖÜß"}
        {    680 "Polski: ąęśżźćń"}
        {    660 "Ελληνικά: Αθήνα"}
        {    640 "Русский: Москва"}
        {    620 "Symbole: → ⇒ ✓ ★ ∑"}
        "} {"
        {    $pdf text $txt -x 50 -y $y}
        "}"
        {$pdf endPage; $pdf write -file multi.pdf; $pdf destroy}
    }}
    {title "Bekannte Grenzen" type table mono 0 content {
        {{Bidi (Arabisch/Hebr.)} {pdf4tcl macht KEINEN Right-to-Left-Reorder}}
        {{Shaping}           {keine OpenType-Features (Ligaturen, Marks)}}
        {{CJK Vertical}      {nicht unterstuetzt}}
        {{HarfBuzz}          {Plan ab pdf4tcl 0.10 (geplant) -- nicht heute}}
        {{Workaround}        {Text vorher selbst reorderen + zeichnen}}
    }}
    {title "Mit pdf4tcllib::unicode::safeText" type code content {
        {package require pdf4tcllib 0.2}
        {pdf4tcllib::fonts::init   ;# legt automatisch CID-DejaVu an}
        {set sans [pdf4tcllib::fonts::fontSans]   ;# liefert cidSans}
        {$pdf setFont 11 $sans}
        {pdf4tcllib::unicode::safeText $pdf "α + β = γ" -x 50 -y 700}
        {# safeText prueft Glyphverfuegbarkeit, ersetzt fehlende mit U+FFFD}
    }}
    {title "Stolperfallen" type hint content {
        {Reihenfolge: loadBaseTrueTypeFont (oder createBaseTrueTypeFont mit Bytes) MUSS VOR createFontSpecCID kommen.}
        {Disk-Pfad zur TTF MUSS bestehen wenn loadBaseTrueTypeFont laeuft -- spaeter Move bricht nicht (eingebettet), aber Re-Run schon.}
        {Bei Fehler "no glyph for U+xxxx": Font hat das Zeichen nicht -- DejaVu ist breit, NotoSans noch breiter.}
        {Mehrere Sprachen + Bold + Italic = mehrere loadBaseTrueTypeFont-Aufrufe + entsprechend createFontSpecCID.}
        {pdf4tcllib::unicode::safeText (Helper-Layer) ist sicherer als rohes $pdf text bei gemischten Codepoints.}
    }}
}
