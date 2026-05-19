title    "Windows 11 -- Cheat Sheet"
subtitle "Tastenkürzel, Snap, Einstellungen, Terminal, System"
sections {
    {title "Windows-Taste & System" type table mono 0 content {
        {{Start / Suche}     {Win  (Suche durch Tippen)}}
        {{Einstellungen}     {Win+I}}
        {{Sperren}           {Win+L}}
        {{Desktop anzeigen}  {Win+D}}
        {{Ausführen}         {Win+R}}
        {{Explorer}          {Win+E}}
        {{Quick-Access-Menü} {Win+X  (PowerUser-Menü)}}
        {{Task-Manager}      {Strg+Shift+Esc}}
        {{Screenshot Bereich} {Win+Shift+S  (Snipping Tool)}}
        {{Screenshot Fenster} {Alt+Druck}}
        {{Screenshot Voll}   {Druck   oder   Win+Druck (speichert sofort)}}
        {{Diktat / Voice}    {Win+H}}
    }}
    {title "Zwischenablage & Text" type table mono 0 content {
        {{Kopieren}          {Strg+C}}
        {{Ausschneiden}      {Strg+X}}
        {{Einfügen}          {Strg+V}}
        {{Clipboard-History} {Win+V   (mehrere Einträge -- wichtig!)}}
        {{Rückgängig}        {Strg+Z}}
        {{Wiederholen}       {Strg+Y  oder  Strg+Shift+Z}}
        {{Alles markieren}   {Strg+A}}
        {{Suchen}            {Strg+F}}
        {{Emoji-Popup}       {Win+.   (Punkt)}}
    }}
    {title "Fenster & Snap" type table mono 0 content {
        {{Snap links}        {Win+Links}}
        {{Snap rechts}       {Win+Rechts}}
        {{Maximieren / Restore} {Win+Hoch}}
        {{Minimieren / Restore} {Win+Runter}}
        {{Snap Layouts}      {Win+Z   oder Hover auf Maximieren-Button}}
        {{Auf Monitor verschieben} {Win+Shift+Links/Rechts}}
        {{Fenster wechseln}  {Alt+Tab}}
        {{Fenster schließen} {Alt+F4}}
        {{Task View}         {Win+Tab}}
    }}
    {title "Virtuelle Desktops" type table mono 0 content {
        {{Neuer Desktop}     {Win+Strg+D}}
        {{Desktop schließen} {Win+Strg+F4}}
        {{Desktop wechseln}  {Win+Strg+Links / Win+Strg+Rechts}}
        {{Übersicht}         {Win+Tab}}
    }}
    {title "Explorer & Dateien" type table mono 0 content {
        {{Umbenennen}        {F2}}
        {{Löschen Papierkorb} {Entf}}
        {{Löschen endgültig} {Shift+Entf}}
        {{Neuer Ordner}      {Strg+Shift+N}}
        {{Adressleiste}      {Alt+D}}
        {{Eine Ebene hoch}   {Alt+Hoch  oder  Backspace}}
        {{Vorschau-Bereich}  {Alt+P}}
        {{Pfad kopieren}     {Shift+Rechtsklick -> Als Pfad kopieren}}
    }}
    {title "Terminal & PowerShell" type table mono 1 content {
        {{Windows Terminal}  {Win+X -> Terminal   oder   wt}}
        {{Als Admin}         {Win+X -> Terminal (Admin)   oder   Strg+Shift bei Klick}}
        {{PowerShell}        {powershell   oder   pwsh (Core)}}
        {{Eingabeaufforderung} {cmd}}
        {{WSL}               {wsl   oder   wsl -d Debian   ;# Distros: wsl -l -v}}
        {{IP-Konfiguration}  {ipconfig /all}}
        {{Pfad-Verzeichnis}  {where COMMAND   ;# wo liegt EXE}}
    }}
    {title "Nützliche .msc / .cpl" type table mono 1 content {
        {{Geräte-Manager}    {devmgmt.msc}}
        {{Computerverwaltung} {compmgmt.msc}}
        {{Datenträgerverwaltung} {diskmgmt.msc}}
        {{Dienste}           {services.msc}}
        {{Ereignisanzeige}   {eventvwr.msc}}
        {{Benutzerverwaltung} {lusrmgr.msc   ;# nicht in Home}}
        {{Gruppenrichtlinien} {gpedit.msc    ;# nicht in Home}}
        {{Systeminfo}        {msinfo32}}
        {{Erweiterte System-Eigenschaften} {sysdm.cpl}}
        {{Energie}           {powercfg.cpl}}
        {{Netzwerk}          {ncpa.cpl}}
    }}
    {title "Eingabe & Layout" type table mono 0 content {
        {{Layout wechseln}   {Win+Leertaste}}
        {{Layout dauerhaft}  {Einstellungen -> Zeit & Sprache -> Sprache & Region}}
        {{Bildschirmtastatur} {osk   oder   Win+Strg+O}}
        {{Bedienungshilfen}  {Win+U}}
        {{Sticky Keys aus}   {Einstellungen -> Bedienungshilfen -> Tastatur -> Einrastfunktion}}
    }}
    {title "Hinweise" type hint content {
        {Win+V Clipboard-History muss einmalig aktiviert werden (erstes Öffnen fragt nach).}
        {Copilot-Taste (neue Tastaturen): Win+C -- in EU ggf. anderes Verhalten je Build.}
        {Klassischer Rechtsklick (volles Kontextmenü 10er-Stil): Shift+F10 oder Shift+Rechtsklick.}
        {Schnellstart deaktivieren bei Dual-Boot (Admin): powercfg /h off.}
        {Druck-Taste kann Snipping Tool öffnen: Einstellungen -> Bedienungshilfen -> Tastatur.}
        {Standard-Browser per URI-Schema: Einstellungen -> Apps -> Standard-Apps.}
    }}
}
