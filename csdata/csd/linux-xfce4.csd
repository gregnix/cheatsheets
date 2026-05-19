title    "Linux XFCE4 -- Cheat Sheet"
subtitle "Fenster, Panel, Terminal, Einstellungen, Tastenkürzel"
sections {
    {title "Standard-Tastenkürzel (XFWM4)" type table mono 0 content {
        {{Terminal}          {Ctrl+Alt+T (wenn konfiguriert)}}
        {{Fenster schließen} {Alt+F4}}
        {{Maximieren}        {Alt+F10 oder Doppelklick Titelleiste}}
        {{Minimieren}        {Alt+F9}}
        {{Alle minimieren}   {Strg+Alt+D -- Desktop zeigen}}
        {{Fenster wechseln}  {Alt+Tab / Alt+Shift+Tab}}
        {{Fenster-Menü}      {Alt+Leertaste}}
        {{Workspace links}   {Strg+Alt+Links}}
        {{Workspace rechts}  {Strg+Alt+Rechts}}
        {{Sperren}           {Strg+Alt+L (mit xfce4-screensaver/light-locker)}}
    }}
    {title "Fenster platzieren (Tiling)" type table mono 0 content {
        {{Links halb}        {Super+Links (wenn xfwm4-Tiling aktiv)}}
        {{Rechts halb}       {Super+Rechts}}
        {{Oben halb}         {Super+Oben}}
        {{Unten halb}        {Super+Unten}}
        {{Maximieren}        {Super+Hoch (in neueren Versionen)}}
        {{Immer oben}        {Rechtsklick Titelleiste -> Immer oben}}
        {{Aufrollen}         {Rechtsklick Titelleiste -> Aufrollen}}
    }}
    {title "Whisker-Menü / Anwendungen" type table mono 0 content {
        {{Menü öffnen}       {Super-Taste oder Strg+Esc (konfigurierbar)}}
        {{Suchen}            {Nach Menü-Öffnen direkt tippen}}
        {{Favoriten}         {Rechtsklick auf Eintrag -> Zu Favoriten}}
        {{Panel bearbeiten}  {Rechtsklick Panel -> Panel -> Panel bearbeiten}}
        {{Panel-Plugin}      {Rechtsklick Panel -> Neue Elemente hinzufügen}}
    }}
    {title "Dateien & Terminal" type table mono 1 content {
        {{Dateimanager}      {thunar  oder  exo-open --launch FileManager}}
        {{Aktuelles Verz.}   {xdg-open .}}
        {{Als Root öffnen}   {pkexec thunar  ;# nur mit Vorsicht!}}
        {{Settings Manager}  {xfce4-settings-manager}}
        {{Fensterverwaltung} {xfwm4-settings}}
        {{Tastatur-Settings} {xfce4-keyboard-settings}}
        {{Display-Settings}  {xfce4-display-settings}}
        {{Standard-Apps}     {xfce4-mime-settings}}
    }}
    {title "Workspaces" type table mono 0 content {
        {{Anzahl ändern}     {Einstellungen -> Arbeitsflächen}}
        {{Benennen}          {Einstellungen -> Arbeitsflächen -> Namen}}
        {{Fenster verschieben} {Rechtsklick Titelleiste -> Auf Arbeitsfläche}}
        {{Per Skript}        {wmctrl -r TITEL -t N    ;# Fenster auf Workspace N}}
        {{Per Skript (Pos.)} {wmctrl -a TITEL         ;# Fenster aktivieren}}
    }}
    {title "Panel & Plugins" type table mono 0 content {
        {{Neues Panel}       {Rechtsklick Panel -> Panel -> Neues Panel}}
        {{Plugin hinzufügen} {Rechtsklick Panel -> Neue Elemente hinzufügen}}
        {{Genmon}            {Beliebige Shell-Ausgabe im Panel anzeigen}}
        {{Docklike Taskbar}  {xfce4-docklike-plugin (mac-like Dock)}}
        {{PulseAudio}        {xfce4-pulseaudio-plugin}}
        {{Netzwerk}          {nm-applet (Network-Manager)}}
    }}
    {title "Compositor (Effekte/Schatten)" type table mono 1 content {
        {{Status anzeigen}   {xfconf-query -c xfwm4 -p /general/use_compositing}}
        {{Einschalten}       {xfconf-query -c xfwm4 -p /general/use_compositing -s true}}
        {{Ausschalten}       {xfconf-query -c xfwm4 -p /general/use_compositing -s false}}
        {{GUI-Einstellungen} {xfwm4-settings -> Reiter Compositor}}
    }}
    {title "System-Befehle (Terminal)" type table mono 1 content {
        {{Session beenden}   {xfce4-session-logout}}
        {{Screenshot}        {xfce4-screenshooter}}
        {{Task-Manager}      {xfce4-taskmanager}}
        {{Power-Settings}    {xfce4-power-manager-settings}}
        {{Standardterminal}  {exo-preferred-applications  ;# unter 'Werkzeuge'}}
    }}
    {title "Eigene Tastenkürzel" type list content {
        {Einstellungen -> Tastatur -> Tastenkürzel zur Anwendung}
        {Befehl 'exo-open --launch WebBrowser' -> Hotkey festlegen}
        {Befehl 'xdg-open .' -> aktuelles Verzeichnis im Dateimanager}
        {Befehl 'wmctrl -a "Fenstertitel"' -> Fenster aktivieren}
        {Befehl 'xdotool key F11' -> Fenster Vollbild togglen}
    }}
    {title "Hinweise" type hint content {
        {Super = Windows-Taste -- in xfce4-keyboard-settings prüfen ob aktiv.}
        {Tiling-Shortcuts hängen von xfwm4-Version und Theme ab -- ggf. xfwm4-tweaks-settings.}
        {Wayland: XFCE-Wayland-Session ist experimentell -- nicht alle X11-Tools (xev, xclip) funktionieren.}
        {Debian: Paket xfce4-goodies installiert viele Extra-Plugins (genmon, docklike, weather, ...).}
        {Mauseinstellungen sind je nach Treiber unter Maus/Touchpad oder xinput.}
    }}
}
