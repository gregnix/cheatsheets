title    "Tk Widget-Familie -- Cheat Sheet"
subtitle "Core-Widgets vs. ttk -- Uebersicht, Wann was, Themes"
sections {
    {title "Zwei Familien" type table mono 0 content {
        {{Core (Classic)}    {Tk-eigene Widgets seit Tk 1.0 (1991) -- monolithischer Stil}}
        {{ttk (Themed)}      {Themable Widgets seit 8.5 -- plattform-natives Aussehen}}
        {{Mischen}           {moeglich, aber konsistente Optik nur in einer Familie}}
        {{Default-Empfehlung} {ttk wo verfuegbar, Core nur wo ttk fehlt (Listbox, Text, Canvas, Menu, Scale-Spezialfaelle)}}
    }}
    {title "Core-Widgets (Classic)" type table mono 1 content {
        {{button}            {button .b -text OK -command cmd}}
        {{label}             {label .l -text Hi}}
        {{entry}             {entry .e -textvariable v}}
        {{checkbutton}       {checkbutton .c -variable v}}
        {{radiobutton}       {radiobutton .r -variable v -value x}}
        {{listbox}           {listbox .lb -listvariable items}  1}
        {{text}              {text .t -wrap word -width 40 -height 10}}
        {{canvas}            {canvas .c -width 400 -height 300}}
        {{menu}              {menu .m -tearoff 0}}
        {{scale}             {scale .s -from 0 -to 100 -orient horizontal}}
        {{scrollbar}         {scrollbar .sb -orient vertical}}
        {{frame}             {frame .f -relief groove -borderwidth 2}}
        {{toplevel}          {toplevel .top}}
        {{spinbox}           {spinbox .sp -from 0 -to 100}}
        {{message}           {message .m -text "..." -aspect 200}}
    }}
    {title "ttk-Widgets (Themed)" type table mono 1 content {
        {{ttk::button}       {ttk::button .b -text OK -command cmd}}
        {{ttk::label}        {ttk::label .l -text Hi}}
        {{ttk::entry}        {ttk::entry .e -textvariable v}}
        {{ttk::checkbutton}  {ttk::checkbutton .c -variable v}}
        {{ttk::radiobutton}  {ttk::radiobutton .r -variable v -value x}}
        {{ttk::combobox}     {ttk::combobox .cb -values {a b c}}}
        {{ttk::treeview}     {ttk::treeview .tv -columns {col1 col2}}}
        {{ttk::notebook}     {ttk::notebook .nb}}
        {{ttk::progressbar}  {ttk::progressbar .pb -mode determinate}}
        {{ttk::frame}        {ttk::frame .f -padding 8}}
        {{ttk::labelframe}   {ttk::labelframe .lf -text "Group"}}
        {{ttk::panedwindow}  {ttk::panedwindow .pw -orient horizontal}}
        {{ttk::scale}        {ttk::scale .s -from 0 -to 100}}
        {{ttk::scrollbar}    {ttk::scrollbar .sb -orient vertical}}
        {{ttk::spinbox}      {ttk::spinbox .sp -from 0 -to 100}}
        {{ttk::sizegrip}     {ttk::sizegrip .sg}}
        {{ttk::separator}    {ttk::separator .s -orient horizontal}}
    }}
    {title "Nur in einer Familie" type table mono 0 content {
        {{Listbox / Text / Canvas / Menu} {nur Core -- ttk hat keine Aequivalente}}
        {{Treeview / Notebook}            {nur ttk -- Core hat keine Tree- und Tab-Komponenten}}
        {{Progressbar}                    {nur ttk}}
        {{Sizegrip / Separator}           {nur ttk}}
    }}
    {title "ttk-Themes" type table mono 1 content {
        {{Liste}             {ttk::style theme names}}
        {{Aktuelles}         {ttk::style theme use}}
        {{Wechseln}          {ttk::style theme use clam}}
        {{Linux Default}     {X11: default (nicht clam)}}
        {{Win Default}       {vista, xpnative, winnative}}
        {{macOS Default}     {aqua}}
        {{Universal}         {alt, classic, default, clam}}
    }}
    {title "Style-System (ttk)" type code content {
        {ttk::style configure TButton -padding 6 -font {Helvetica 11}}
        {ttk::style configure Big.TButton -font {Helvetica 18}}
        {ttk::button .b -style Big.TButton -text Klick}
        {ttk::style map TButton -background {active red disabled gray}}
        {ttk::style layout TButton  ;# Layout zeigen}
        {ttk::style element names   ;# alle Element-Namen}
    }}
    {title "Verbreitete Optionen" type table mono 0 content {
        {{-text}             {Beschriftung (Button, Label, ...)}}
        {{-textvariable}     {Variable mit Inhalt verknuepft (Label, Entry)}}
        {{-command}          {Callback bei Klick (Button, Checkbutton)}}
        {{-variable}         {Variable fuer Zustand (Check/Radio)}}
        {{-state}            {normal | disabled | readonly}}
        {{-padding (ttk)}    {Padding nur in ttk-Widgets}}
        {{-padx/-pady}       {Geometry-Padding (vom Layout)}}
    }}
    {title "Stolperfallen" type hint content {
        {ttk-Widgets ignorieren -bg / -fg / -relief -- ueber ttk::style steuern. ttk hoert NICHT auf option add.}
        {Mischen von Core und ttk im selben Container -> inkonsistente Optik (Hintergrundfarbe).}
        {ttk::treeview braucht -columns + -show "tree headings" + Tag-Bindings via .tv tag bind.}
        {Kein ttk::listbox -- mit ttk::treeview ohne Spalten oder ttk::combobox ohne -values arbeiten.}
    }}
}
