title    "Canvas Text, Bild, Scroll -- Cheat Sheet"
subtitle "Text-Optionen, Photo, Region — tk / tkpath / tko"
sections {
    {title "Text auf klassischem tk::canvas" type table mono 0 content {
        {{-text}             {Inhalt}}
        {{-font}             {Tk-Fontbeschreibung}}
        {{-anchor}           {center n ne e se s sw w nw}}
        {{-fill}             {Farbe}}
        {{-width}            {Umbruchbreite}}
        {{-justify}          {left center right}}
        {{-angle}            {Rotation (unterstützt)}}
    }}
    {title "Text — tkpath ptext" type table mono 0 content {
        {{-text}             {Inhalt}}
        {{-fontfamily}       {Schriftfamilie}}
        {{-fontsize}         {Größe}}
        {{-fontweight}       {normal bold …}}
        {{-fontslant}        {roman italic …}}
        {{-textanchor}       {start | middle | end}}
        {{-fill}             {Farbe}}
    }}
    {title "Text — tko::path text" type table mono 0 content {
        {{-text}             {Inhalt}}
        {{-fontfamily}       {Schriftfamilie}}
        {{-fontsize}         {Größe}}
        {{-fontweight}       {normal bold …}}
        {{-fontslant}        {roman italic …}}
        {{-textanchor}       {start | middle | end}}
        {{-fill}             {Farbe}}
    }}
    {title "PDF-Export: fontmap" type table mono 0 content {
        {{-fontmap}          {$pdf canvas … -fontmap {TkName PDFName …}}  1}
        {{Zweck}             {Tk-Font → eingebettete PDF-Fonts}}
        {{Hinweis}           {fehlende Zuordnung: Ersatz oder Standard}}
    }}
    {title "Bilder (Photo)" type table mono 0 content {
        {{image create}      {image create photo … — Daten laden}  1}
        {{create image}      {.c create image x y -image $photo}  1}
        {{tkpath}            {pimage — Bounding/Rechteck beachten}}
        {{update}            {vor bbox — sonst falsche Abmessungen}}
    }}
    {title "Scrollregion & Scrollbars" type table mono 0 content {
        {{-scrollregion}     {.c configure -scrollregion {x1 y1 x2 y2}}  1}
        {{-xscrollcommand}   {Verbindung zu scrollbar set}}
        {{-yscrollcommand}   {Verbindung zu scrollbar set}}
        {{xview moveto}      {.c xview moveto fraktion}}
    }}
    {title "Baseline & PDF" type hint content {
        {pdf4tcl: Text-Y oft Baseline — nicht wie manche UI-Erwartungen (Oberkante).}
        {Unterschiedliche Backends: Optionen nicht 1:1 mischen — siehe canvas-tkpath und canvas-tko.}
    }}
    {title "Hinweise" type list content {
        {Photo: GIF, PNG, PPM u. a. — Format von Tk-Build abhängig.}
        {Große Scrollflächen: Region klein halten oder virtuelles Canvas — Performance.}
        {Export: canvas-pdf-export.csd für den Aufruf $pdf canvas …}
    }}
}
