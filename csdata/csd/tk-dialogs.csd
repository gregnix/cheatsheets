title    "Tk Standard-Dialoge -- Cheat Sheet"
subtitle "tk_messageBox, tk_getOpenFile, tk_chooseDirectory, tk_chooseColor, tk_dialog"
sections {
    {title "Uebersicht" type table mono 0 content {
        {{tk_messageBox}     {Info / Warnung / Fehler / Bestaetigung}}
        {{tk_getOpenFile}    {Datei zum Lesen waehlen}}
        {{tk_getSaveFile}    {Datei zum Schreiben (mit Ueberschreib-Warnung)}}
        {{tk_chooseDirectory} {Verzeichnis waehlen}}
        {{tk_chooseColor}    {Farbe waehlen (RGB)}}
        {{tk_dialog}         {Generischer Dialog (Tk 9: weiter klassisch, kein ttk)}}
    }}
    {title "tk_messageBox" type table mono 1 content {
        {{Aufruf}            {tk_messageBox -title T -message M -icon I -type T}}
        {{-icon}             {info | warning | error | question}}
        {{-type}             {ok | okcancel | yesno | yesnocancel | retrycancel | abortretryignore}}
        {{-default}          {ok | yes | no | cancel | retry  -- Default-Button}}
        {{-detail}           {zweite Zeile (kleiner Font)}}
        {{-parent}           {.parent  -- modal zu diesem Toplevel}}
        {{Rueckgabe}         {Button-Name als String: ok, yes, no, cancel, ...}}
    }}
    {title "messageBox -- Beispiele" type code content {
        {tk_messageBox -message "Datei gespeichert" -icon info}
        {set ans [tk_messageBox -title "Loeschen?" -icon question -type yesno -message "Wirklich?"]}
        "if {$ans eq \"yes\"} { ... }"
        {tk_messageBox -icon error -title Fehler -message "Datei nicht gefunden" -detail $path}
    }}
    {title "tk_getOpenFile" type table mono 1 content {
        {{-title}            {Dialog-Titel}}
        {{-initialdir}       {Start-Verzeichnis}}
        {{-initialfile}      {vorausgewaehlter Dateiname}}
        {{-filetypes}        {Liste {{Beschreibung} {Pattern}} ...}}
        {{-defaultextension} {.txt -- bei Eingabe ohne Extension anhaengen}}
        {{-multiple}         {1  -- mehrere Dateien (gibt Liste zurueck)}}
        {{-parent}           {.parent}}
        {{Rueckgabe}         {Pfad oder leer (Cancel)}}
    }}
    {title "filetypes -- Format" type code content {
        "set types {"
        {    {"Text Files"     {.txt .md}}}
        {    {"Tcl Scripts"    {.tcl .tm}}}
        {    {"Image Files"    {.png .jpg .gif}}}
        {    {"All Files"      *}}
        "}"
        {set f [tk_getOpenFile -filetypes $types -initialdir [pwd]]}
        "if {$f ne \"\"} { processFile $f }"
    }}
    {title "tk_getSaveFile" type code content {
        {set f [tk_getSaveFile -title "Speichern als" -initialfile "report.pdf" -defaultextension .pdf -filetypes {{"PDF" {.pdf}} {"All" *}}]}
        "if {$f ne \"\"} { exportTo $f }"
    }}
    {title "tk_chooseDirectory" type code content {
        {set dir [tk_chooseDirectory -title "Ordner waehlen" -initialdir [file dirname [pwd]] -mustexist 1]}
        "if {$dir ne \"\"} { set ::workdir $dir }"
    }}
    {title "tk_chooseColor" type code content {
        {# Liefert Hex-Farbe wie "#ff8000" oder leer bei Cancel}
        {set c [tk_chooseColor -title "Farbe waehlen" -initialcolor "#3366ff"]}
        "if {$c ne \"\"} { .canvas configure -bg $c }"
    }}
    {title "tk_dialog -- generisch" type code content {
        {# tk_dialog WIN TITLE TEXT BITMAP DEFAULT BUTTON1 BUTTON2 ...}
        {set rc [tk_dialog .d "Auswahl" "Was tun?" question 0 "Speichern" "Verwerfen" "Abbrechen"]}
        {# Rueckgabe: Index des gedrueckten Buttons (0 = erster)}
        "switch $rc {"
        {    0 { saveAndClose }}
        {    1 { closeWithoutSave }}
        {    default { return }}
        "}"
    }}
    {title "Plattform-Abweichungen" type table mono 0 content {
        {{Linux/X11}         {Native GTK/Qt-Dialoge nur mit zenity-Wrapper, sonst Tk-eigen}}
        {{Windows}           {nutzt native Windows-Dialoge -- Layout vom OS}}
        {{macOS}             {nutzt native NSOpenPanel/NSAlert -- minimaler}}
        {{Falle}             {-icon question wird auf macOS oft als info dargestellt}}
        {{Multi-Select}      {-multiple 1 nur in tk_getOpenFile, NICHT tk_getSaveFile}}
    }}
    {title "Stolperfallen" type hint content {
        {messageBox blockiert den Aufrufer modal (eigener Mini-Eventloop) -- in Coroutinen / async Code: nicht im laufenden Schritt aufrufen.}
        {File-Dialog (getOpenFile/Save/Directory): Cancel liefert "" (leerer String). pruefe mit if {$f ne ""}. messageBox liefert dagegen "cancel"/"no"/"yes" als Button-Name.}
        {-parent ist wichtig fuer modale Bindung -- ohne erscheint Dialog mglw. hinter dem Hauptfenster.}
        {Pfade unter Windows: tk_getOpenFile gibt Forward-Slashes, exec-Befehle wollen oft Backslash.}
        {tk_messageBox in Test-Skripten: blockt -- nutze tk_dialog mit timer oder mock im Test.}
    }}
}
