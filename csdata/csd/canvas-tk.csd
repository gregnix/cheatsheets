title    "Tk canvas — Cheat Sheet"
subtitle "create, coords, Tags, Events, Ansicht"
sections {
    {title "Widget & Koordinaten" type table mono 1 content {
        {{create}            {.c create type coords ?-option value …?}}
        {{coords}            {.c coords id ?x0 y0 …? — lesen oder setzen}}
        {{bbox}              {.c bbox tagOrId ?…? — umschließendes Rechteck}}
        {{canvasx/y}         {.c canvasx screenx ?gridspacing? — Fenster→Canvas}}
    }}
    {title "Item-Typen (Auswahl)" type table mono 0 content {
        {{line}              {Gerade oder Polylinie}}
        {{polygon}           {geschlossenes Polygon}}
        {{rectangle}         {Rechteck x1 y1 x2 y2}}
        {{oval}              {Ellipse im umschreibenden Rechteck}}
        {{arc}               {Bogen — -start -extent -style}}
        {{text}              {Text — -text -font -anchor -fill -width -angle}}
        {{image}             {photo/image — -image}}
        {{window}            {eingebettetes Widget}}
    }}
    {title "Tags & Suche" type table mono 1 content {
        {{addtag}            {.c addtag tag searchSpec  -- z.B. .c addtag selected withtag current}}
        {{dtag}              {.c dtag id ?tag?}}
        {{find}              {.c find … — overlapping, withtag, closest, …}}
        {{raise/lower}       {.c raise id ?aboveThis?; .c lower id ?belowThis?}}
    }}
    {title "Transformation & löschen" type table mono 1 content {
        {{move}              {.c move id dx dy}}
        {{scale}             {.c scale tagOrId xOrigin yOrigin xScale yScale}}
        {{delete}            {.c delete idOrTag}}
        {{itemconfigure}     {.c itemconfigure id -fill …}}
    }}
    {title "Scrollen & Region" type table mono 1 content {
        {{-scrollregion}     {.c configure -scrollregion {x1 y1 x2 y2}}}
        {{xview/yview}       {.c xview moveto / .c yview …}}
        {{-xscrollcommand}   {mit scrollbar verbinden}  0}
    }}
    {title "Events" type table mono 0 content {
        {{bind}              {.c bind tagOrId <Button-1> script}  1}
        {{bind all}          {.c bind all <Key> …}}
        {{focus}             {focus .c — Tastatur für Canvas}}
    }}
    {title "Beispiele" type code content {
        {set id [.c create line 0 0 100 50 -fill blue -width 2]}
        {.c itemconfigure $id -fill red}
        {.c move $id 10 0}
        {.c create text 50 50 -text "Hi" -anchor nw}
    }}
    {title "Hinweise" type list content {
        {Koordinaten: Ursprung oben-links des Canvas; y nach unten positiv.}
        {Tags: logische Gruppen — gleicher Tag auf vielen Items.}
        {Sehr große Zeichenflächen: scrollregion und Scrollbars setzen.}
    }}
}
