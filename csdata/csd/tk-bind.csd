title    "Tk bind -- Cheat Sheet"
subtitle "Events an Widgets -- Pattern, Modifier, Substitutions"
sections {
    {title "Syntax" type table mono 0 content {
        {{Form}              {bind tag ?pattern? ?+? script}  1}
        {{bind class}        {bind Button <Return> {…}  ;# Tag = Widgetklasse, kein Subkommando class}  1}
        {{Rueckgabe}         {bei Abfrage: gebundenes Script oder leer}}
        {{Plus}              {Plus vor Script: an bestehendes Binding anhaengen}}
    }}
    {title "Pattern-Aufbau" type table mono 1 content {
        {{Format}            {<MODIFIER-...MODIFIER-TYPE-DETAIL>}}
        {{Beispiele}         {<Button-1>, <Key-Return>, <Control-c>, <Shift-Up>}}
        {{Virtuelle Events}  {<<Paste>>, <<Selection>>, <<TreeviewSelect>>}}
    }}
    {title "Modifier" type table mono 1 content {
        {{<Control-X>}       {Strg+X gedrueckt}}
        {{<Shift-X>}         {Shift+X}}
        {{<Alt-X>}           {Alt+X (Meta auf Mac)}}
        {{<Mod1-X>}          {Mod1 (oft Alt)}}
        {{<Command-X>}       {Cmd auf macOS}}
        {{<Double-Button-1>} {Doppelklick}}
        {{<Triple-Button-1>} {Dreifachklick}}
        {{Mehrfach}          {<Control-Shift-Tab> -- mehrere Modifier kombinierbar}}
    }}
    {title "Typische Event-Typen" type table mono 0 content {
        {{<ButtonPress-1>}   {auch kurz <Button-1> oder <1>}}
        {{<ButtonRelease-1>} {Loslassen}}
        {{<B1-Motion>}       {Maus mit gedruecktem Button 1 bewegen}}
        {{<KeyPress>}        {beliebige Taste, auch <Key>}}
        {{<KeyPress-Return>} {Eingabetaste; analog <Key-Escape>, <Key-Up>}}
        {{<Enter> / <Leave>} {Maus ueber Widget / verlaesst Widget}}
        {{<FocusIn> / <FocusOut>} {Tastatur-Fokus}}
        {{<Configure>}       {Groesse/Geometrie geaendert}}
        {{<Destroy>}         {Widget wird zerstoert}}
        {{<<Paste>>}         {virtuelle Events -- doppelte Spitzklammern}}
    }}
    {title "Substitutions im Script" type table mono 0 content {
        {{%W}                {Widget-Pfad des Empfaengers}}
        {{%x %y}             {Maus-Position relativ zum Widget}}
        {{%X %Y}              {Maus-Position relativ zum Bildschirm}}
        {{%k}                 {Keycode (numerisch)}}
        {{%K}                 {Keysym als String (z.B. Return)}}
        {{%A}                 {ASCII-Zeichen der Taste}}
        {{%b}                 {Button-Nummer}}
        {{%s}                 {State-Bits (Modifier-Maske)}}
        {{%T %t}              {Event-Typ / Zeitstempel}}
    }}
    {title "Steuerung im Script: break vs return" type table mono 0 content {
        {{break}              {stoppt die GESAMTE bindtags-Kette -- keine weiteren Tags feuern}}
        {{return}             {beendet NUR das aktuelle Script -- naechster bindtag feuert weiter}}
        {{Unterschied}        {break unterdrueckt Class-Default-Behavior; return nicht!}}
        {{Standard-Pattern}   {nach eigenem Handler: break wenn Default unterdrueckt werden soll}}
    }}
    {title "break unterdrueckt Default-Behavior" type code content {
        {# Beispiel: eigene Behandlung + Default unterdruecken:}
        {bind .e <Key-Return> {+}
        {    puts "Enter gedrueckt auf %W"}
        {    break    ;# verhindert Entry-Class-Default}
        {}}
        {# Ohne break: Entry-Class macht nichts mit Return; Text-Class wuerde Newline einfuegen.}
        {# Mit break: nur unser Script laeuft, alle weiteren Bindings unterdrueckt.}
    }}
    {title "bindtags-Reihenfolge" type table mono 0 content {
        {{Widget-Tag}        {z.B. .my.button -- spezifisch fuer Instanz}}
        {{Class-Tag}         {z.B. TButton (ttk) oder Button (Tk)}}
        {{Toplevel-Tag}      {z.B. .my -- das Toplevel-Fenster}}
        {{all-Tag}           {applikationsweit}}
        {{Reihenfolge}       {Widget -> Class -> Toplevel -> all (standardmaessig)}}
        {{aendern}           {bindtags $w [list customtag MyClass all]}}
    }}
    {title "Beispiele" type code content {
        {bind .b <Button-1> { puts "klick auf %W bei (%x,%y)" }}
        {bind .t <Key> { puts "Taste %K -> %A" }}
        {bind all <Escape> { destroy . }}
        {bind .c <Control-c> { copy_selection %W }}
        {bind .c <Double-Button-1> { open_item %W %x %y }}
        {bind .c <B1-Motion> { drag %W %x %y }}
        {bind . <<Paste>> { puts "Paste-Event" }}
    }}
    {title "Hinweise" type list content {
        {bind ohne script: aktuelle Bindung abfragen.}
        {Reihenfolge: bindtags bestimmt, welche Tags zuerst feuern.}
        {Focus: Tastatur-Events oft nur wenn Widget Focus hat (focus .w).}
        {break vs return: kritischer Unterschied -- break unterdrueckt naechste Tags, return nicht.}
        {ttk-Klassen heissen TButton, TLabel, TEntry usw. (T-Prefix), nicht ttk::button.}
    }}
}
