title    "Tk ttk::treeview -- Cheat Sheet"
subtitle "Tabelle / Baum / Tabelle-mit-Baum -- Spalten, Items, Tags, Selection"
sections {
    {title "Erstellen" type table mono 1 content {
        {{nur Liste}         {ttk::treeview .tv -show tree}}
        {{nur Tabelle}       {ttk::treeview .tv -columns {col1 col2} -show headings}}
        {{Baum + Tabelle}    {ttk::treeview .tv -columns {a b} -show {tree headings}}}
        {{mit Scrollbars}    {-yscrollcommand {.sb set}}}
        {{selectmode}        {-selectmode browse|extended|none}}
    }}
    {title "Spalte #0 -- Tree-Spalte" type table mono 0 content {
        {{Was}               {erste Spalte ist immer die Tree-Spalte (Items + Icons + Children)}}
        {{Header}            {.tv heading #0 -text "Name"}}
        {{Konfig}            {.tv column #0 -width 200 -anchor w}}
        {{Datenspalten}      {referenzieren via Index oder Spaltenname (#1, name, ...)}}
    }}
    {title "Spalten konfigurieren" type code content {
        {.tv heading name -text "Name" -anchor w -command [list sortBy name]}
        {.tv heading size -text "Groesse" -anchor e}
        {.tv column name -width 200 -minwidth 50 -stretch 1 -anchor w}
        {.tv column size -width 80  -anchor e}
    }}
    {title "Items einfuegen" type code content {
        {# Wurzel -- parent ist {} (leer)}
        {set id [.tv insert {} end -text "Alice" -values {30 USA}]}
        {# Mit eigener ID}
        {.tv insert {} end -id user42 -text "Bob" -values {25 DE}}
        {# Children}
        {.tv insert $id end -text "Adresse" -values {Hauptstr.}}
        {# Position end | 0 | INDEX}
        {.tv insert {} 0 -text "Erste Zeile"}
    }}
    {title "Items abfragen / aendern" type table mono 1 content {
        {{children}          {.tv children $parent  ;# Liste der Kind-IDs}}
        {{parent}            {.tv parent $id}}
        {{exists}            {.tv exists $id}}
        {{set/get}           {.tv set $id col ?value?}}
        {{item -text}        {.tv item $id -text "Neu"}}
        {{item -values}      {.tv item $id -values {30 USA}}}
        {{move}              {.tv move $id $newparent INDEX}}
        {{delete}            {.tv delete $id ?$id2 ...?}}
        {{detach}            {.tv detach $id  ;# ohne Loeschen aushaengen}}
    }}
    {title "Selection" type table mono 1 content {
        {{Liste}             {.tv selection  ;# Liste IDs}}
        {{set}               {.tv selection set $id}}
        {{add / remove}      {.tv selection add $id;  .tv selection remove $id}}
        {{toggle}            {.tv selection toggle $id}}
        {{<<TreeviewSelect>>} {bind .tv <<TreeviewSelect>> { ... }}}
        {{see}               {.tv see $id  ;# scrollt sichtbar}}
        {{focus}             {.tv focus $id}}
    }}
    {title "Tags + Styling" type code content {
        {# Tag-Definition}
        {.tv tag configure warn -background "#ffe0e0" -foreground "#a00000"}
        {.tv tag configure bold -font {TkDefaultFont 10 bold}}
        {# Tag setzen}
        {.tv item $id -tags {warn bold}}
        {# Tag-Bindings (separater Pfad zu .tv-Bindings)}
        {.tv tag bind warn <Button-1> { puts "Warning clicked" }}
    }}
    {title "Bindings" type table mono 0 content {
        {{<<TreeviewSelect>>} {Selection geaendert}}
        {{<<TreeviewOpen>>}   {Item aufgeklappt (children werden sichtbar)}}
        {{<<TreeviewClose>>}  {Item zugeklappt}}
        {{<Double-1>}         {oft fuer Action: 'aktivieren / oeffnen'}}
        {{Tag-Bindings}       {.tv tag bind TAG EVENT SCRIPT}}
    }}
    {title "Beispiel: Tabelle mit Sort + Click" type code content {
        {package require Tk}
        "ttk::treeview .tv -columns {name age} -show headings -selectmode browse"
        {.tv heading name -text Name -command [list sortCol name]}
        {.tv heading age  -text Alter -command [list sortCol age]}
        {.tv column  age -anchor e -width 60}
        "foreach row {{Alice 30} {Bob 25} {Carol 40}} {"
        {    .tv insert {} end -values $row}
        "}"
        {pack .tv}
        {bind .tv <<TreeviewSelect>> { puts "now: [.tv selection]" }}
    }}
    {title "Stolperfallen" type hint content {
        {-show steuert Sichtbarkeit: {tree headings} fuer Baum+Header. Default ist {tree headings}.}
        {Spalte #0 ist immer die Tree-Spalte -- mit -text bestueckt, NICHT mit -values.}
        {-values kann weniger oder mehr Werte als -columns enthalten -- ueberzaehlige werden ignoriert, fehlende bleiben leer. Tk ist tolerant.}
        {Tag-Bindings haben eigenen Pfad: bind .tv und .tv tag bind sind UNABHAENGIG.}
        {ttk::treeview ersetzt das fehlende ttk::listbox -- ohne -columns + -show tree.}
    }}
}
