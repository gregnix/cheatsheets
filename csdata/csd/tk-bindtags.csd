title    "Tk bindtags -- Cheat Sheet"
subtitle "Event-Reihenfolge -- welches Binding zuerst"
sections {
    {title "Syntax" type table mono 0 content {
        {{Form}              {bindtags window ?tagList?}  1}
        {{Abfrage}           {ohne tagList: aktuelle Tag-Liste zurueck}}
        {{Setzen}            {mit tagList: Reihenfolge der Bindings festlegen}}
    }}
    {title "Standard-Reihenfolge (vierstufig)" type table mono 0 content {
        {{1. Widget-Pfad}    {z.B. .b -- spezifisch fuer diese Instanz}}
        {{2. Widget-Klasse}  {z.B. TButton (ttk) oder Button (Tk)}}
        {{3. Toplevel}       {z.B. . -- das Toplevel-Fenster}}
        {{4. all}            {globale Bindings}}
        {{Hinweis}           {exakte Klasse via [winfo class $w] -- nicht raten}}
    }}
    {title "Klassennamen (Achtung Tk vs ttk!)" type table mono 1 content {
        {{Tk Button}         {Button}}
        {{ttk::button}       {TButton  (T-Prefix!)}}
        {{Tk Entry}          {Entry}}
        {{ttk::entry}        {TEntry}}
        {{Tk Label}          {Label}}
        {{ttk::label}        {TLabel}}
        {{Tk Frame}          {Frame}}
        {{ttk::frame}        {TFrame}}
        {{ttk::treeview}     {Treeview}}
        {{Pruefen}           {[winfo class $w] -- liefert echten Klassennamen}}
    }}
    {title "Logik" type table mono 0 content {
        {{Ablauf}            {bindtags von links nach rechts abarbeiten}}
        {{break}             {stoppt GESAMTE bindtags-Kette -- keine weiteren Tags}}
        {{return}            {beendet NUR aktuelles Script -- naechste Tags feuern weiter}}
        {{Default-Verhalten} {Class-Bindings enthalten oft Default-Behavior (z.B. Text editieren)}}
    }}
    {title "Typische Nutzung" type table mono 0 content {
        {{eigener Tag}       {bindtags .w [list MyTag [winfo class .w] [winfo toplevel .w] all]}  1}
        {{Gruppen}           {gemeinsamer Tag fuer mehrere Widgets}}
        {{Dialoge}           {Reihenfolge vor class/all anpassen}}
        {{Read-only Text}    {Class-Tag weglassen: bindtags .t [list .t [winfo toplevel .t] all]}}
    }}
    {title "Beispiele" type code content {
        {# Aktuelle Tags anzeigen}
        {bindtags .t}
        {#  -> .t Text . all   (vierstufig!)}
        {# Eigene Klasse vor Standard-Class einfuegen}
        {bindtags .txt [list .txt Editor [winfo class .txt] [winfo toplevel .txt] all]}
        {bind Editor <Control-s> { save }}
        {# Beispiel ttk::button: Klasse ist TButton, nicht ttk::button}
        {ttk::button .b -text OK}
        {bindtags .b}
        {#  -> .b TButton . all}
    }}
    {title "Hinweise" type list content {
        {bindtags aendern die Reihenfolge der Script-Ausfuehrung -- nicht die Event-Generierung.}
        {ttk-Klassennamen sind TButton/TLabel/TEntry... (T-Prefix), nicht ttk::button etc.}
        {Toplevel-Tag erlaubt fenster-spezifische Bindings (z.B. nur in einem Dialog).}
        {Zusammen mit bind: erst bindtags verstehen, dann bind setzen.}
    }}
}
