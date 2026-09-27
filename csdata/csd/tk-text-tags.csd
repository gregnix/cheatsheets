title    "Tk text -- Tag-System -- Cheat Sheet"
subtitle "Tags fuer Styling, Bindings, Marks, Indizes"
sections {
    {title "Grundprinzip" type table mono 0 content {
        {{Was}               {Tags markieren Bereiche fuer Style + Events}}
        {{Anwenden}          {.t tag add NAME idx1 idx2}}
        {{Konfigurieren}     {.t tag configure NAME -OPT VALUE  ;# erst dann sichtbar}}
        {{Entfernen}         {.t tag remove NAME idx1 idx2}}
        {{Loeschen}          {.t tag delete NAME ?NAME ...?}}
    }}
    {title "Indizes" type table mono 1 content {
        {{Zeile.Spalte}      {1.0 = Anfang, 1.5 = 5 chars in Zeile 1}}
        {{end}               {hinter dem letzten Zeichen}}
        {{insert}            {Cursor-Position}}
        {{Markenname}        {benannte Markierung (z.B. anchor)}}
        {{lineend / linestart} {1.0 lineend = Zeilenende}}
        {{wordend / wordstart} {Wortgrenze}}
        {{N chars}           {insert + 5 chars  -- relativ}}
        {{N lines}           {insert + 1 lines}}
    }}
    {title "Style-Optionen" type table mono 1 content {
        {{-foreground}       {Vordergrund-Farbe (nicht -fg: das ist -fgstipple)}}
        {{-background}       {Hintergrund-Farbe (nicht -bg: das ist -bgstipple)}}
        {{-font}             {{Helvetica 12 bold}}}
        {{-underline}        {1 / 0}}
        {{-overstrike}       {1 / 0}}
        {{-justify}          {left | center | right}}
        {{-relief}           {raised | sunken | flat | ...}}
        {{-borderwidth}      {Pixel}}
        {{-spacing1/2/3}     {Abstand vor / zwischen / nach Zeilen}}
        {{-lmargin1 / -lmargin2 / -rmargin} {Einrueckung}}
        {{-wrap}             {none | char | word}}
    }}
    {title "Tags anwenden" type code content {
        {.t insert end "Hello World\n"}
        {.t tag add bold 1.0 1.5}
        {.t tag configure bold -font {TkDefaultFont 12 bold}}
        {# Mehrere Tags auf einer Stelle moeglich -- Reihenfolge bestimmt Style-Prio}
        {.t tag add red 1.0 1.5}
        {.t tag configure red -foreground red}
    }}
    {title "Tag-Stack / Prioritaet" type table mono 1 content {
        {{tag raise}         {.t tag raise red bold  ;# red ueber bold}}
        {{tag lower}         {.t tag lower bold red}}
        {{cget}              {.t tag cget NAME -foreground}}
        {{names}             {.t tag names ?INDEX?}}
        {{ranges}            {.t tag ranges NAME  ;# Liste {idx1 idx2 ...}}}
        {{nextrange}         {.t tag nextrange NAME idx1 ?idx2?}}
    }}
    {title "Tag-Bindings (Events)" type code content {
        {# Tag-spezifischer Event}
        {.t tag bind link <Enter> { .t configure -cursor hand2 }}
        {.t tag bind link <Leave> { .t configure -cursor xterm }}
        {.t tag bind link <Button-1> { openLink %x %y }}
        {# WICHTIG: nach Selektion mit "end -1 chars" arbeiten}
        {.t tag add link [.t index "current wordstart"] [.t index "current wordend"]}
    }}
    {title "Marks (stabile Positionen)" type code content {
        {# Marks bewegen sich mit dem Text mit -- Indices nicht}
        {.t mark set start 1.0}
        {.t mark gravity start left   ;# left|right -- Reaktion auf Insert}
        {.t mark unset start}
        {.t mark names                 ;# Liste aller Marks}
        {# Standard-Marks: insert (Cursor), current (Maus)}
    }}
    {title "Suchen + Tag" type code content {
        {# Markup nach Pattern}
        {set start 1.0}
        "while {1} {"
        {    set pos [.t search -count len -- $pattern $start end]}
        {    if {$pos eq ""} break}
        {    .t tag add highlight $pos "$pos + $len chars"}
        {    set start "$pos + $len chars"}
        "}"
        {.t tag configure highlight -background yellow}
    }}
    {title "Stolperfallen" type hint content {
        {tag configure VOR oder NACH tag add -- die Konfig wirkt sofort, aber Tag muss exist. (configure erstellt ihn).}
        {Tag-Prioritaet bestimmt Style-Ueberlagerung -- bei Konflikt: spaetestes tag add gewinnt nicht, sondern Stack-Order.}
        {Unicode in regsub/string-Operationen kann U+0085 (NEL) trimmen -- mit string trim $s " \t" arbeiten.}
        {-wrap word braucht Whitespace zum Wraappen, sonst entartet Layout -- bei Mono-Code -wrap none.}
        {tag add mit "end" enthaelt das automatisch eingefuegte Newline -- besser "end -1 chars" verwenden.}
    }}
}
