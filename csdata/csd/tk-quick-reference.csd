title    "Tk Quick Reference (8.6 / 9.0) -- Cheat Sheet"
subtitle "Widgets, Ttk, Geometry, Events, Canvas, Text -- alles auf einen Blick"
sections {
    {title "Tk Setup" type code content {
        {package require Tk}
        {# . ist das Root-Toplevel; existiert automatisch}
        {wm title . "Meine App"}
        {wm geometry . 600x400+200+100   ;# WxH+X+Y in Pixel}
        {set b [ttk::button .ok -text "OK" -command {puts ok}]; pack $b}
        {# wish startet Eventloop autom.; bei tclsh+Tk auch (kein 'vwait forever' noetig)}
    }}
    {title "Widget-Pfade" type table mono 1 content {
        {{.}                 {Root-Toplevel, immer da}}
        {{.frame}            {Kind von .}}
        {{.frame.button}     {verschachtelt; Pfad MUSS mit . anfangen}}
        {{Regel}             {jeder Teil mit Buchstabe/Underscore (NICHT .1)}}
        {{toplevel .dlg}     {neues Fenster mit eigenem Pfad}}
        {{destroy .frame}    {weg samt allen Kindern}}
    }}
    {title "Klassische Widgets" type table mono 1 content {
        {{label}              {label .l -text "Hi"}}
        {{button}             {button .b -text OK -command {puts ok}}}
        {{entry}              {entry .e -textvariable v -width 20}}
        {{text}               {text .t -wrap word -width 60 -height 10}}
        {{listbox}            {-listvariable items -selectmode extended}}
        {{canvas}             {-width 400 -height 300 -background white}}
        {{frame}              {-borderwidth 1 -relief sunken}}
        {{toplevel}           {neues Fenster (siehe wm)}}
        {{menu}               {menu .m  ;# fuer .config -menu .m}}
        {{checkbutton}        {-variable on -text Aktiv}}
        {{radiobutton}        {-variable mode -value full -text Voll}}
        {{scale}              {-from 0 -to 100 -orient horizontal}}
        {{scrollbar}          {-command {.t yview}}}
        {{spinbox}            {-from 0 -to 10 -increment 1}}
        {{message}            {-text "Mehrzeilig" -width 200 (selten)}}
        {{menubutton}         {classic; ttk-Aequivalent: ttk::menubutton}}
    }}
    {title "Ttk Widgets (themed)" type table mono 1 content {
        {{ttk::label}        {wie classic, OHNE -bg/-fg (via Styles)}}
        {{ttk::button}       {analog}}
        {{ttk::entry}        {+ -validate -validatecommand}}
        {{ttk::combobox}     {-values {a b c} -textvariable v}}
        {{ttk::checkbutton}  {analog tk}}
        {{ttk::radiobutton}  {analog tk}}
        {{ttk::scale}        {analog}}
        {{ttk::progressbar}  {-mode determinate|indeterminate}}
        {{ttk::spinbox}      {-from -to -values, themed}}
        {{ttk::frame}        {Container}}
        {{ttk::labelframe}   {Container mit Titel: -text "Optionen"}}
        {{ttk::notebook}     {.nb add $page -text "Tab"}}
        {{ttk::panedwindow}  {ressize-bares Split-Layout}}
        {{ttk::treeview}     {Tree+Tabelle: -columns; "#0" ist Tree-Spalte}}
        {{ttk::sizegrip}     {Resize-Eck im Toplevel}}
        {{ttk::separator}    {-orient horizontal|vertical}}
        {{ttk::menubutton}   {Menu-Trigger im ttk-Stil}}
        {{Empfehlung}        {neue Apps: ttk::* + ttk::style theme}}
    }}
    {title "Gemeinsame Optionen" type table mono 1 content {
        {{-text}             {Label-Text (Button, Label, ...)}}
        {{-textvariable}     {bidirektional an Tcl-Variable gebunden}}
        {{-variable}         {check/radio/scale -> Tcl-Variable}}
        {{-command}          {Callback (Button, Scale, ...)}}
        {{-width / -height}  {Groesse (Widget-spezifische Einheit)}}
        {{-padx / -pady}     {internes Padding}}
        {{-bg -fg}           {tk classic: Farben (ttk via Style!)}}
        {{-font}             {"Helvetica 12" oder named font}}
        {{-relief}           {flat raised sunken ridge solid groove}}
        {{-borderwidth}      {Rahmen-Breite}}
        {{-anchor}           {n s e w ne nw se sw center}}
        {{-justify}          {left right center -- mehrzeiliger Text}}
        {{-state}            {normal disabled (ttk: !active !disabled)}}
        {{-cursor}           {arrow hand2 xterm watch ...}}
        {{-takefocus}        {0/1 -- vom Tab-Focus uebersprungen}}
    }}
    {title "Geometry: pack" type code content {
        {pack .a -side top -fill x -expand 0 -padx 5 -pady 5}
        {pack .b .c -side left -fill both -expand 1   ;# mehrere auf einmal}
        {# -side: top (default) | bottom | left | right}
        {# -fill: none | x | y | both}
        {# -expand: 0|1  -anchor: n s e w nsew ...}
        {# -before WIDGET / -after WIDGET}
        {pack forget .a   ;# entfernt aus pack, Widget bleibt erhalten}
        {pack info .a    ;# aktuelle pack-Optionen}
        {pack slaves .  ;# alle Kinder (Tk 8); 'content' ab 8.7+/9}
    }}
    {title "Geometry: grid" type code content {
        {grid .a -row 0 -column 0 -sticky nsew -padx 5 -pady 5}
        {grid .b -row 0 -column 1 -columnspan 2 -sticky ew}
        {# -sticky: n s e w Komb. (z.B. "ew" = horizontal fuellen)}
        {# -columnspan / -rowspan  -ipadx / -ipady}
        {grid columnconfigure . 1 -weight 1   ;# Spalte 1 waechst mit}
        {grid rowconfigure . 0 -weight 1 -minsize 50}
        {grid configure .a -sticky w   ;# nachtraeglich aendern}
        {grid forget .a   ;# entfernen}
        {grid size .   ;# {cols rows} der Master}
    }}
    {title "Geometry: place" type code content {
        {place .a -x 50 -y 100 -width 100 -height 30}
        {place .a -relx 0.5 -rely 0.5 -anchor center   ;# relativ zum Parent}
        {place .a -x 10 -rely 1.0 -anchor sw -relwidth 1.0 -width -20}
        {# -relwidth / -relheight: 0.0 .. 1.0 vom Parent}
        {place forget .a}
        {# place IST mit pack ODER grid mischbar (Overlay-Pattern!)}
        {# NICHT mischbar: pack + grid auf Kindern desselben Parent}
    }}
    {title "Events / bind" type table mono 1 content {
        {{bind}              {bind W EV SCRIPT}}
        {{<Button-1>}        {Linksklick (1=L 2=Mitte 3=R 4/5=Scrollrad)}}
        {{<Double-Button-1>} {Doppelklick}}
        {{<ButtonRelease-1>} {Loslassen}}
        {{<KeyPress-Return>} {Taste; auch <Return> <Escape> <Tab> <space>}}
        {{<KeyPress>}        {jede Taste; %A=Zeichen %K=Keysym}}
        {{<Motion>}          {Maus-Bewegung; %x %y im Widget}}
        {{<Enter> <Leave>}   {Maus betritt/verlaesst Widget}}
        {{<Configure>}       {Groesse/Position aendert sich}}
        {{<FocusIn/Out>}     {Tastatur-Focus}}
        {{<Destroy>}         {Widget wird zerstoert}}
        {{Modifier}          {Shift Control Alt Meta Command -- <Control-s>}}
        {{Sequenz}           {<Control-x><Control-s> -- mehrere Tasten}}
        {{Virtual Events}    {<<Copy>> <<Paste>> <<ComboboxSelected>>}}
        {{event generate}    {event generate $w <<MeinEvent>>}}
        {{break / continue}  {break stoppt weitere Bindings (in der Tag-Kette)}}
    }}
    {title "bind %-Codes" type table mono 1 content {
        {{%W}                {Widget-Pfad}}
        {{%x %y}             {Pointer-Position relativ zum Widget}}
        {{%X %Y}             {Pointer-Position relativ zum Bildschirm}}
        {{%K}                {Keysym (Return, a, BackSpace, ...)}}
        {{%A}                {ASCII-Zeichen (leer bei Funktionstasten)}}
        {{%k}                {Keycode (System-spezifisch)}}
        {{%s}                {State-Modifier (Shift+Ctrl als Maske)}}
        {{%b}                {Mausknopf-Nummer}}
        {{%d}                {Detail (Virtual-Event-spezifisch)}}
        {{%T}                {Event-Typ-Nummer}}
        {{Achtung}           {nur in bind-Script; sicher: bind W <K> [list h %A %K]}}
    }}
    {title "bindtags" type code content {
        {bindtags .e   ;# z.B. {.e Entry . all}}
        {# Reihenfolge: Widget -> Klasse -> Toplevel -> all}
        {# 'break' im fruehen Tag unterdrueckt spaetere}
        {bindtags .e {.e MyExtraTag Entry . all}   ;# eigene Klasse einfuegen}
        {bind MyExtraTag <Key-F1> {puts help}   ;# eigene Klasse-Bindings}
    }}
    {title "wm (Window Manager)" type table mono 1 content {
        {{wm title}          {wm title W "Titel"}}
        {{wm geometry}       {"WxH+X+Y"; ohne Arg lesen}}
        {{wm protocol}       {WM_DELETE_WINDOW SCRIPT -- Close-Button abfangen}}
        {{wm withdraw}       {verstecken (Pendant: deiconify)}}
        {{wm deiconify}      {wieder zeigen}}
        {{wm iconify}        {minimieren}}
        {{wm state}          {normal | iconic | withdrawn | zoomed}}
        {{wm attributes}     {-fullscreen 1 / -alpha 0.5 / -topmost 1}}
        {{wm minsize}        {wm minsize W w h; auch maxsize}}
        {{wm resizable}      {wm resizable W 1 0   (hor./vert.)}}
        {{wm transient}      {Dialog-Stil; folgt Parent beim Minimieren}}
        {{wm iconphoto}      {Fenster-Icon (PNG-Photo)}}
        {{wm overrideredirect} {borderlos (z.B. Splash)}}
    }}
    {title "winfo" type table mono 1 content {
        {{winfo exists}      {0/1 -- besser als 'catch' bei Pfaden}}
        {{winfo class}       {Tk-Klasse: Button, Entry, Toplevel, ...}}
        {{winfo children}    {direkte Kinder}}
        {{winfo parent}      {Eltern-Widget}}
        {{winfo toplevel}    {zugehoeriges Toplevel}}
        {{winfo geometry}    {"WxH+X+Y" String}}
        {{winfo width}       {auch height, x, y (Pixel)}}
        {{winfo reqwidth}    {auch reqheight (gewuenschte Groesse)}}
        {{winfo screenwidth} {auch screenheight (in Pixel)}}
        {{winfo pointerxy}   {Mausposition (global)}}
        {{winfo rgb}         {winfo rgb $w color -> RGB-Triple}}
        {{winfo ismapped}    {1 wenn sichtbar}}
        {{winfo viewable}    {1 wenn samt Eltern sichtbar}}
        {{winfo screen}      {Display-Name (X11)}}
    }}
    {title "Fonts" type code content {
        {font families   ;# Liste verfuegbarer Familien}
        {font create titleFont -family "Helvetica" -size 14 -weight bold}
        {.label configure -font titleFont   ;# named font, aenderbar zur Laufzeit}
        {font configure titleFont -size 16   ;# alle Nutzer updaten sich}
        {# Inline-Spec: 'family size ?style?' z.B. "Helvetica 12 italic"}
        {.label configure -font {Courier 11}}
        {font metrics titleFont   ;# -ascent -descent -linespace -fixed}
        {font measure titleFont "abc"   ;# Breite in Pixel}
        {# Standard-Fonts: TkDefaultFont TkTextFont TkFixedFont TkMenuFont}
        {# TkHeadingFont TkCaptionFont TkSmallCaptionFont TkIconFont TkTooltipFont}
    }}
    {title "Farben" type table mono 1 content {
        {{Hex RGB}           {#RRGGBB (8-bit) / #RGB (4-bit) / #RRRRGGGGBBBB}}
        {{Named}             {red blue snow gray50 ... (X11-Farben)}}
        {{System}            {SystemWindow SystemHighlight (Win); systemBlue (mac)}}
        {{Transparent}       {KEIN Default -- ttk-Style oder -bg leer}}
        {{winfo rgb}         {. lightblue -> {44032 53248 59904}  (16-bit/Kanal)}}
    }}
    {title "Standard-Dialoge" type table mono 1 content {
        {{tk_messageBox}     {-type yesno|okcancel|ok|retrycancel -message MSG -icon info|warning|error|question}}
        {{tk_getOpenFile}    {-filetypes {{"Text" .txt}} -multiple 1}}
        {{tk_getSaveFile}    {-defaultextension .txt -confirmoverwrite 1}}
        {{tk_chooseDirectory} {-initialdir HOME -mustexist 1}}
        {{tk_chooseColor}    {-initialcolor #ff0000 -parent .}}
        {{tk_popup}          {tk_popup .menu $x $y  ;# Context-Menue}}
        {{tk_dialog}         {classic; modernere Alternative: Toplevel + grab set}}
        {{tk_focusFollowsMouse} {Focus-Modell (Maus statt Click)}}
    }}
    {title "Canvas-Items" type table mono 1 content {
        {{create line}       {.c create line x1 y1 x2 y2 ... -fill blue -arrow last}}
        {{create rectangle}  {.c create rectangle x1 y1 x2 y2 -fill yellow}}
        {{create oval}       {Bounding-Box, NICHT Center+Radius!}}
        {{create polygon}    {.c create polygon $coords -smooth 1}}
        {{create arc}        {-start 0 -extent 90 -style pieslice}}
        {{create text}       {-text "Hi" -anchor nw -font TkDefaultFont}}
        {{create image}      {-image $photo -anchor center}}
        {{create bitmap}     {-bitmap @file.xbm   ;# selten}}
        {{create window}     {-window .embedded -anchor nw  ;# Widget IM Canvas}}
        {{-tags}             {-tags {grid line1}   ;# spaeter ansprechbar}}
    }}
    {title "Canvas-Operationen" type table mono 1 content {
        {{coords}            {.c coords ID ?xy...?   ;# lesen oder setzen}}
        {{move}              {.c move ID dx dy}}
        {{itemconfigure}     {.c itemconfigure ID -fill red}}
        {{delete}            {.c delete ID|TAG  (TAG 'all' loescht alles)}}
        {{addtag}            {.c addtag TAG closest x y}}
        {{find closest}      {.c find closest x y}}
        {{find overlapping}  {.c find overlapping x1 y1 x2 y2}}
        {{find withtag}      {.c find withtag TAG}}
        {{bind}              {.c bind ID|TAG <Button-1> SCRIPT (Item-Event!)}}
        {{bbox}              {.c bbox ID|all -> {x1 y1 x2 y2}}}
        {{scale}             {.c scale ID xC yC sx sy}}
        {{raise / lower}     {Z-Order steuern}}
        {{xview / yview}     {Scrollen -- mit -scrollregion und scrollbar}}
    }}
    {title "Text-Widget" type code content {
        {set t .t; text $t -wrap word -font TkFixedFont}
        {$t insert end "Hello\n"}
        {$t insert end "fett" bold "  und kursiv" italic   ;# direkt mit Tags}
        {$t tag configure bold -font {TkDefaultFont 10 bold}}
        {$t tag configure italic -foreground blue -font {TkDefaultFont 10 italic}}
        {$t tag bind bold <Button-1> {puts "bold geklickt"}}
        {$t get 1.0 end   ;# "line.column" oder 'end', 'end-1c'}
        {$t delete 2.0 3.0   ;# Zeile 2 weg}
        {$t see end   ;# scrollt zu Position}
        {$t search -nocase "muster" 1.0 end   ;# liefert Index oder ""}
        {$t mark set INSERT 2.5   ;# Cursor verschieben}
        {$t edit undo / redo / modified   ;# Undo seit Tk 8.4 default an}
    }}
    {title "Menus" type code content {
        {set m [menu .menubar -tearoff 0]}
        {. configure -menu $m   ;# am Toplevel anhaengen}
        {set fm [menu $m.file -tearoff 0]; $m add cascade -label File -menu $fm}
        {$fm add command -label "Open..." -accelerator "Ctrl+O" -command openFile}
        {$fm add separator}
        {$fm add checkbutton -label "Bold" -variable bold}
        {$fm add radiobutton -label "Left"  -variable align -value left}
        {$fm add command -label "Quit" -command exit}
        {# Popup-Menue:}
        {bind .canvas <Button-3> {tk_popup $ctxMenu %X %Y}}
    }}
    {title "Ttk Style & Themes" type code content {
        {ttk::style theme names   ;# clam alt default classic vista aqua}
        {ttk::style theme use clam}
        {ttk::style configure TButton -font {Helvetica 11} -padding 6}
        {ttk::style map TButton -background [list active "#5599FF"] -foreground [list disabled gray]}
        {ttk::style layout TButton   ;# zeigt Layout-Definition}
        {# Custom Style: eigener Name + .Klasse}
        {ttk::style configure Danger.TButton -foreground white -background red}
        {ttk::button .b -text "Loeschen" -style Danger.TButton}
        {# Per-Widget: -style. States: $w state {!disabled}; $w instate disabled}
    }}
    {title "Tk-Variablen + Eventloop" type table mono 1 content {
        {{tk_version}        {Major.Minor: "8.6" "9.0"}}
        {{tk_patchLevel}     {voller String "8.6.14"}}
        {{tk_library}        {Pfad zur Tk-Library}}
        {{tk_strictMotif}    {1 = OSF/Motif-Look (historisch)}}
        {{after N script}    {nach N ms; ID -> 'after cancel ID'}}
        {{after idle}        {beim naechsten Idle (nach Layout)}}
        {{after N}           {N ms BLOCKIEREND (kein Eventloop -- VORSICHT)}}
        {{update}            {alle Events + redraw (Re-entrancy-Risiko!)}}
        {{update idletasks}  {nur Idle/Layout/Redraw -- sicher}}
        {{vwait}             {vwait varname -- auf Variable warten}}
        {{tkwait}            {tkwait variable v / window W / visibility W}}
    }}
    {title "Modern Tk (8.7 / 9.0)" type table mono 1 content {
        {{tk fontchooser}    {show / hide / configure -- nativer Font-Dialog}}
        {{tk busy}           {tk busy hold .   ;# blockt Input + Wait-Cursor}}
        {{tk windowing-}     {tk windowingsystem -> x11 | win32 | aqua}}
        {{tk scaling}        {DPI-Faktor (typ. 1.33 fuer 96dpi)}}
        {{Tk 9 SVG}          {photo .. -file logo.svg (tkImgSVGnano nativ)}}
        {{Dark Mode}         {Tk 9 erkennt System-Theme (macOS, Win11)}}
        {{Bidi}              {Tk 9 --enable-bidi: SheenBidi + HarfBuzz}}
        {{tk::PrintDialog}   {neuer Druck-Dialog (Tk 9)}}
        {{tk inactive}       {ms seit letztem Input}}
        {{tk caret}          {tk caret W -x -y -height (IME/Caret-Pos)}}
    }}
    {title "Bilder / photo" type table mono 1 content {
        {{photo erstellen}   {set i [image create photo -file logo.png]}}
        {{bitmap}            {image create bitmap (einfarbig, XBM)}}
        {{configure}         {$img configure -data BASE64 / -file PATH}}
        {{copy}              {$img copy src -from x1 y1 x2 y2 -to ...}}
        {{blank}             {alles transparent setzen}}
        {{put}               {$img put #ff0000 -to x y   ;# Pixel-Farbe}}
        {{write}             {$img write file.png -format png}}
        {{Img-Erweiterung}   {package require Img -- JPEG TIFF BMP (8.6 + 9)}}
        {{Tk 9 SVG nativ}    {auch ohne Img: -file logo.svg -format svg}}
    }}
    {title "Clipboard / Selection" type code content {
        {clipboard clear; clipboard append "Hallo Welt"}
        {set txt [clipboard get]   ;# wirft wenn leer/falsche Codierung}
        {# X11-Selection (primary, anderes als Clipboard!):}
        {selection get   ;# aktuelle primary Selektion}
        {selection clear -displayof .}
        {selection handle .e {proc {offset maxBytes} { ... }}   ;# eigene Selektion}
    }}
    {title "Stolperfallen" type hint content {
        {pack und grid NICHT auf demselben Parent fuer dessen Kinder mischen -- Tk blockiert mit Endlos-Schleife.}
        {place IST mit pack ODER grid mischbar -- ueblich fuer Overlays (z.B. Spinner ueber Form).}
        {ttk-Widgets ignorieren -bg/-fg/-font -- nur via ttk::style. Fehler kommt oft als "unknown option".}
        {bind im SCRIPT: %-Codes werden VOR list-Quote ersetzt; sichere Form: bind W <Key> [list handler %A %K].}
        {after N ohne script BLOCKIERT -- Eventloop steht. Fuer Sleep mit Events: 'vwait dummy' nach after N {set dummy 1}.}
        {update kann re-entrant aufrufen (Klick im Callback waehrend update) -- 'update idletasks' ist sicherer.}
        {Canvas oval: Bounding-Box (x1 y1 x2 y2), NICHT Center+Radius. Fuer Center: x1=$cx-$r y1=$cy-$r ...}
        {Text-Indices: "1.0" = Anfang (Zeile 1, Char 0). "end" geht 1 Zeichen ueber Inhalt -- "end-1c" fuer letztes echtes Zeichen.}
        {wm protocol WM_DELETE_WINDOW NICHT setzen = Close-Button zerstoert Toplevel; mit Handler kann man verhindern.}
        {treeview-Spalten via -columns; KEY heisst NIE "#0" -- "#0" ist die Tree-Spalte selbst.}
    }}
}
