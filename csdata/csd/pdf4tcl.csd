title    "pdf4tcl 0.9.4.25 -- Cheat Sheet"
subtitle "github.com/gregnix/pdf4tcl"
sections {
    {title "Setup" type code content {
        {lappend auto_path /pfad/zu/pdf4tcl}
        {package require pdf4tcl 0.9.4.25}
        {set pdf [pdf4tcl::new %AUTO% -paper a4 -orient true]}
        {$pdf startPage}
        {# ... zeichnen ...}
        {$pdf endPage}
        {$pdf write -file out.pdf  ;# oder: -chan $ch}
        {$pdf destroy}
    }}
    {title "Text" type table mono 1 content {
        {{setFont}           {$pdf setFont 12 Helvetica}}
        {{text}              {$pdf text "Hallo" -x 50 -y 100}}
        {{drawTextBox}       {$pdf drawTextBox x y w h txt -align left}}
        {{getStringWidth}    {$pdf getStringWidth $str -font Helvetica -size 12}}
        {{Fonts}             {Helvetica Times-Roman Courier (+ Bold/Oblique)}  0}
    }}
    {title "Farben" type table mono 1 content {
        {{setFillColor}      {$pdf setFillColor r g b  ;# 0.0-1.0}}
        {{setStrokeColor}    {$pdf setStrokeColor r g b}}
        {{setAlpha}          {$pdf setAlpha 0.5}}
    }}
    {title "Formen" type table mono 1 content {
        {{line}              {$pdf line x1 y1 x2 y2}}
        {{rectangle}         {$pdf rectangle x y w h -filled 1}}
        {{roundedRect}       {$pdf roundedRect x y w h -radius 8 -filled 1}}
        {{oval}              {$pdf oval cx cy rx ry  -- Mittelpunkt + Radien (NICHT x y w h!)}}
        {{circle}            {$pdf circle x y r}}
        {{polygon}           {$pdf polygon x1 y1 x2 y2 ...}}
        {{arc}               {$pdf arc x0 y0 rx ry phi extend  -- Mittelpunkt + Radien + Start-Winkel + Spannweite}}
    }}
    {title "Linien-Stil" type table mono 1 content {
        {{setLineWidth}      {$pdf setLineWidth 2}}
        {{setLineDash}       {$pdf setLineDash 6 3  ;# on off}}
        {{setLineStyle}      {$pdf setLineStyle width ?dashPattern?  -- Zahl fuer Linienbreite, opt. Dash-Pattern als Liste; KEINE Stilnamen!}}
    }}
    {title "Seiten + Koordinaten" type table mono 1 content {
        {{startPage}         {startPage ?-paper a3? ?-landscape 1?}}
        {{getDrawableArea}   {lassign [$pdf getDrawableArea] w h}}
        {{getPageSize}       {lassign [$pdf getPageSize] w h}}
        {{inPage}            {$pdf inPage  ;# 1/0}}
        {{currentPage}       {$pdf currentPage  ;# 1-basiert}}
        {{orient}            {-orient true: y=0 oben, nach unten}  0}
    }}
    {title "Papierformate (0.9.4.25)" type table mono 0 content {
        {{A-Serie}           {a0..a10, 2a0, 4a0}}
        {{B-Serie}           {b0..b10}}
        {{C-Serie}           {c0..c10  (Umschlaege)}}
        {{US}                {letter legal ledger 11x17}}
        {{Abfragen}          {pdf4tcl::getPaperSize a4}  1}
    }}
    {title "Bilder" type table mono 1 content {
        {{addImage}          {set id [$pdf addImage file.jpg]}}
        {{putImage}          {$pdf putImage $id x y -width 100}}
    }}
    {title "Transformation" type table mono 1 content {
        {{gsave}             {$pdf gsave}}
        {{grestore}          {$pdf grestore}}
        {{rotate}            {$pdf rotate 90  -- NUR Winkel; Pivot via gsave/translate}}
        {{translate}         {$pdf translate dx dy}}
        {{scale}             {$pdf scale sx sy}}
        {{transform}         {$pdf transform a b c d e f}}
        {{Hinweis}           {gsave/grestore um Zustand sichern}  0}
    }}
    {title "Font Metrics" type table mono 1 content {
        {{getStringWidth}    {getStringWidth str -font H. -size 12}}
        {{getFontMetric}     {$pdf getFontMetric ascend  ;# auch descend / bboxb / bboxt / fixed}}
        {{getLineHeight}     {$pdf getLineHeight}}
        {{Metriken}          {ascend descend bboxb bboxt fixed}  0}
    }}
    {title "Ausgabe (write)" type table mono 1 content {
        {{-file}             {$pdf write -file output.pdf}}
        {{-chan}             {$pdf write -chan $ch  ;# NEU 0.9.4.25}}
        {{stdout}            {$pdf write  ;# nach stdout}}
        {{get}               {set d [$pdf get]  ;# als String}}
    }}
    {title "Gradienten" type table mono 1 content {
        {{linearGradient}    {$pdf linearGradient x1 y1 x2 y2 color1 color2  -- nur zwei Farben (kein Stops-Liste!)}}
        {{radialGradient}    {$pdf radialGradient cx1 cy1 r1 cx2 cy2 r2 color1 color2  -- zwei Kreise + zwei Farben}}
        {{stops}             {{{0 "1 0 0"} {1 "0 0 1"}}  ;# r g b}}
        {{setBlendMode}      {$pdf setBlendMode Normal|Multiply|...}}
    }}
    {title "Text-Optionen" type table mono 1 content {
        {{newLine}           {$pdf newLine  ;# y += lineSpacing}}
        {{moveTextPos}       {$pdf moveTextPosition dx dy}}
        {{setTextPos}        {$pdf setTextPosition x y}}
        {{getTextPos}        {$pdf getTextPosition  -> x y}}
        {{setLineSpacing}    {$pdf setLineSpacing 1.2}}
        {{drawTextBox}       {-align left|right|center|justify}  0}
        {{}                  {-linesvar N  -newyvar yvar}  0}
    }}
    {title "Lesezeichen + Links" type table mono 1 content {
        {{bookmarkAdd}       {$pdf bookmarkAdd -title "Kapitel" -level 1}}
        {{hyperlinkAdd}      {$pdf hyperlinkAdd x y w h url}}
        {{pageLabel}         {$pdf pageLabel $pageIndex -prefix "A-" -start 1  ;# pageIndex 0-basiert PFLICHT}}
    }}
    {title "Layer (OCG)" type table mono 1 content {
        {{addLayer}          {set id [$pdf addLayer "Ebene 1"]}}
        {{beginLayer}        {$pdf beginLayer $id}}
        {{endLayer}          {$pdf endLayer}}
        {{Hinweis}           {-pdfa 2b+ erlaubt Layer}  0}
    }}
    {title "Encryption" type table mono 0 content {
        {{-encversion}       {pdf4tcl::new ... -encversion 5  -- nur 4 (AES-128, default) oder 5 (AES-256, PDF 2.0)}  1}
        {{-password}         {-userpassword "user" -ownerpassword "owner"  -- volle Namen!}  1}
        {{AES-128}           {V=4/R=4 -- ab 0.9.4.11}}
        {{AES-256}           {V=5/R=6 -- ab 0.9.4.16}}
        {{Kein PDF/A}        {Encryption + PDF/A schliessen sich aus}}
    }}
    {title "Metadata + PDF/A" type table mono 1 content {
        {{metadata}          {$pdf metadata -author "Name" -title "..."}}
        {{-pdfa}             {pdf4tcl::new ... -pdfa 1b|2b|3b}}
        {{addEmbedded}       {$pdf addEmbeddedFile factur-x.xml -mimetype application/xml -description "Factur-X" -afrelationship Data}}
        {{viewerPref}        {$pdf viewerPreferences -fitwindow 1}}
    }}
}
