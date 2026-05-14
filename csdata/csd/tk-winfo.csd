title    "Tk winfo -- Cheat Sheet"
subtitle "Introspection — Widgets, Fenster, Pfade"
sections {
    {title "Häufige Abfragen" type table mono 1 content {
        {{exists}            {winfo exists .w — Widget da?}}
        {{class}             {winfo class .w — z. B. Button, TButton}}
        {{name}              {winfo name .w — letztes Pfadsegment}}
        {{parent}            {winfo parent .w}}
        {{children}          {winfo children .w — direkte Kinder}}
    }}
    {title "Geometrie & Bildschirm" type table mono 1 content {
        {{width}             {winfo width .w / winfo height .w}}
        {{reqwidth}          {winfo reqwidth .w — angeforderte Breite}}
        {{rootx}             {winfo rootx .w / rooty — Bildschirmposition}}
        {{screen}            {winfo screen .w / screendepth …}  0}
    }}
    {title "IDs & Atom" type table mono 0 content {
        {{id}                {winfo id .w — Fenster-ID (X11)}}
        {{pathname}          {winfo pathname id — Rückweg}}
        {{toplevel}          {winfo toplevel .w — nächstes Toplevel}  1}
        {{viewable}          {winfo viewable .w}}
    }}
    {title "Beispiele" type code content {
        {foreach w [winfo children .] { puts $w }}
        {puts [winfo class .b]}
        {wm geometry [winfo toplevel .f]}
        {winfo geometry .f          ;# WxH+X+Y des Widgets selbst}
        {winfo ismapped .f          ;# 1 wenn sichtbar via pack/grid/place}
    }}
    {title "Hinweise" type list content {
        {winfo server . — Server-Infos; bei Wayland/X je nach Tk-Build unterschiedlich.}
        {Viele winfo-Unterbefehle — vollständige Liste: man winfo(n).}
    }}
}
