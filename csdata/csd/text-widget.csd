title    "Tk text widget -- Cheat Sheet"
subtitle "Mehrzeiliger Text — Indexe, Tags, Marken"
sections {
    {title "Erzeugung" type table mono 0 content {
        {{Form}              {text pathName ?-option value …?}  1}
        {{Scroll}            {typisch: scrollbar + yview/xview verbinden}}
        {{-wrap}             {none | char | word}}
        {{-undo}             {Undo aktivieren; Default 0 (aus)}}
        {{edit undo}         {.t edit undo  -- letzten Edit zuruecknehmen}}
        {{edit redo}         {.t edit redo  -- rueckgaengig gemachten Edit wieder ausfuehren}}
        {{edit modified}     {.t edit modified ?bool?  -- "geaendert"-Flag abfragen/setzen}}
        {{edit reset}        {.t edit reset  -- Undo-Stack leeren}}
        {{edit separator}    {.t edit separator  -- Atomarer Undo-Block-Trenner}}
    }}
    {title "Index-Ausdrücke" type table mono 0 content {
        {{line.char}         {z. B. 1.0, Zeile 1 Zeichen 0}}
        {{end}               {Textende}}
        {{insert}            {Einfügemarke}}
        {{sel.first}         {Auswahlanfang (bei Auswahl)}}
        {{@x,y}              {Zeichen an Pixelposition}}
        {{mark}              {Benannte Marke z. B. mymark}}
        {{tag.first}         {Erstes Zeichen mit Tag}}
    }}
    {title "Inhalt" type table mono 1 content {
        {{insert}            {$w insert index text ?tagList …?}}
        {{delete}            {$w delete first ?last?}}
        {{get}               {$w get first ?last?}}
        {{replace}           {$w replace first last chars ?tagList …?}}
        {{search}            {$w search ?-option …? pattern index ?stopIndex?}}
    }}
    {title "Tags" type table mono 0 content {
        {{tag add}           {$w tag add tagName index1 ?index2 …?}  1}
        {{tag ranges}        {$w tag ranges tagName}}
        {{tag configure}     {$w tag configure tagName -font -foreground …}}
        {{bind}              {$w tag bind tagName ?sequence? ?script?}  1}
    }}
    {title "Marken" type table mono 0 content {
        {{mark set}          {$w mark set name index}  1}
        {{mark gravity}      {left | right}}
        {{mark unset}        {$w mark unset name}}
    }}
    {title "Beispiele" type code content {
        {pack [text .t -wrap word] -fill both -expand 1}
        {.t insert end "Hallo\n"}
        {.t tag add bold 1.0 1.5; .t tag configure bold -font {Helvetica 12 bold}}
        {.t search -regexp -- {\d+} 1.0}
    }}
    {title "Hinweise" type list content {
        {Indizes sind Zeichenketten, keine bloßen Zahlen — 1.0 ist erste Zeile Anfang.}
        {Performance: sehr große Widgets — siehe Tk-Doku (Peer-Widgets, virtuelle Ansätze).}
        {clipboard/event: tk_textCopy, <<Cut>>, <<Paste>> oft an text gebunden.}
    }}
}
