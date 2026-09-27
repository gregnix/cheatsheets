title    {pdf4tcl — Mini-API}
subtitle {Dokument · Seite · Text · Grafik}
sections {
    {title {Start & Ende}  type table  mono 1  content {
        {{Paket}           {package require pdf4tcl}}
        {{Neu}             {set pdf [pdf4tcl::new %AUTO% -paper a4 -orient true]}}
        {{Ausgabe}         {$pdf write -file out.pdf; $pdf destroy}}
    }}
    {title {Seite & Koordinaten}  type table  mono 1  content {
        {{Seite}           {$pdf startPage; …; $pdf endPage}}
        {{Ursprung -orient 1} {LINKS OBEN; y waechst nach unten (Default, Tk-konform)}  0}
        {{Ursprung -orient 0} {links unten; y waechst nach oben (PDF-nativ)}  0}
        {{Schrift}         {$pdf setFont 12 Helvetica; $pdf setFont 10 Courier}}
    }}
    {title {Zeichnen}  type table  mono 1  content {
        {{Text}            {$pdf text "Hallo" -x 50 -y 750}}
        {{Textbox}         {$pdf drawTextBox x y w h $txt -align left}}
        {{Linie / Rechteck} {$pdf line x0 y0 x1 y1; $pdf rectangle x y w h -filled 0}}
        {{Farbe}           {$pdf setFillColor r g b; $pdf setStrokeColor r g b}}
    }}
    {title {Beispiel}  type code  content {
        {set pdf [pdf4tcl::new %AUTO% -paper a4 -orient true]}
        {$pdf startPage}
        {$pdf setFont 14 Helvetica-Bold}
        {$pdf text "Titel" -x 50 -y 800}
        {$pdf endPage}
        {$pdf write -file demo.pdf}
        {$pdf destroy}
    }}
    {title {Hinweis}  type hint  content {
        {Konkrete Methoden können je nach pdf4tcl-Version leicht abweichen — in der installierten Version ::pdf4tcl::pdf4tcl nach info methods fragen.}
    }}
}
