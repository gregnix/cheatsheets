title    "Linux Bash -- Historie -- Cheat Sheet"
subtitle "history, readline, fc, Bang-Expansion, HIST*, sichere Nutzung"
sections {
    {title "Schnellzugriff" type table mono 1 content {
        {{History anzeigen}       {history}}
        {{Letzte 20}              {history 20}}
        {{Rueckwaertssuche}       {Ctrl+R}}
        {{Naechster Treffer}      {Ctrl+R erneut}}
        {{Suche verlassen}        {Esc oder Ctrl+G}}
        {{Befehl uebernehmen}     {Pfeil rechts oder Enter, je Readline-Modus}}
        {{Letzten Befehl wiederholen} {!!}}
        {{Letzten sudo nachholen} {sudo !!}}
        {{Letztes Argument}       {!$ oder Alt+.}}
        {{Alle Argumente}         {!*}}
    }}
    {title "Bang-Expansion" type table mono 1 content {
        {{Nach Nummer}            {!123}}
        {{Relativ}                {!-2}}
        {{Praefix}                {!ssh}}
        {{Enthaelt Text}          {!?pattern?}}
        {{Letztes Argument}       {!!:$ oder !$}}
        {{Erstes Argument}        {!!:^}}
        {{Alle Argumente}         {!!:*}}
        {{Argument 2}             {!!:2}}
        {{Bereich}                {!!:2-4}}
        {{Nur anzeigen}           {:p  ;# z. B. !ssh:p}}
    }}
    {title "fc: Befehle bearbeiten" type table mono 1 content {
        {{Letzten im Editor}      {fc}}
        {{Bestimmten Befehl}      {fc 123}}
        {{Bereich bearbeiten}     {fc 120 125}}
        {{Liste ohne Nummern}     {fc -l -n}}
        {{Letzte 10 listen}       {fc -l -10}}
        {{Schnell ersetzen}       {fc -s alt=neu}}
        {{Letzten grep aendern}   {fc -s alt=neu grep   ;# Bash: =, nicht /alt/neu/}}
    }}
    {title "Readline-Navigation" type table mono 1 content {
        {{Zeilenanfang}           {Ctrl+A}}
        {{Zeilenende}             {Ctrl+E}}
        {{Wort zurueck/vor}       {Alt+B / Alt+F}}
        {{Zeile loeschen}         {Ctrl+U}}
        {{Bis Zeilenende loeschen} {Ctrl+K}}
        {{Wort links loeschen}    {Ctrl+W}}
        {{Letztes geloeschtes einfuegen} {Ctrl+Y}}
        {{Bildschirm leeren}      {Ctrl+L}}
        {{Befehl abbrechen}       {Ctrl+C}}
    }}
    {title "HIST Variablen" type table mono 1 content {
        {{History-Datei}          {HISTFILE=~/.bash_history}}
        {{Session-Laenge}         {HISTSIZE=10000}}
        {{Datei-Laenge}           {HISTFILESIZE=20000}}
        {{Zeitstempel}            {HISTTIMEFORMAT="%F %T "}}
        {{Duplikate ignorieren}   {HISTCONTROL=ignoredups}}
        {{Leerzeichen ignorieren} {HISTCONTROL=ignorespace}}
        {{Beides}                 {HISTCONTROL=ignoreboth}}
        {{Duplikate entfernen}    {HISTCONTROL=erasedups}}
        {{Muster ignorieren}      {HISTIGNORE="ls:ll:cd:pwd:exit"}}
    }}
    {title "Empfohlene ~/.bashrc" type code content {
        {HISTSIZE=10000}
        {HISTFILESIZE=20000}
        {HISTCONTROL=ignoreboth:erasedups}
        {HISTTIMEFORMAT="%Y-%m-%d %H:%M:%S "}
        {HISTIGNORE="ls:ll:cd:pwd:exit:history"}
        {shopt -s histappend}
        {shopt -s cmdhist}
        {shopt -s lithist}
        {PROMPT_COMMAND="history -a; history -n; ${PROMPT_COMMAND}"}
    }}
    {title "history Kommando" type table mono 1 content {
        {{Anzeigen}              {history}}
        {{In Datei schreiben}    {history -w}}
        {{An Datei anhaengen}    {history -a}}
        {{Neue Eintraege lesen}  {history -n}}
        {{Datei neu einlesen}    {history -r}}
        {{Session loeschen}      {history -c}}
        {{Eintrag loeschen}      {history -d 123}}
        {{Alles leeren}          {history -c && history -w}}
    }}
    {title "Suchen und Auswerten" type table mono 1 content {
        {{Nach ssh suchen}        {history | grep ssh}}
        {{Nach sudo suchen}       {history | grep '^ *[0-9]*  sudo'}}
        {{Letzte Befehle ohne Nummer} {history | sed 's/^ *[0-9]* *//'}}
        {{Top Kommandos}          {history | sed 's/^ *[0-9]* *//' | awk '{print $1}' | sort | uniq -c | sort -nr | head}}
        {{Datei direkt suchen}    {grep ssh ~/.bash_history}}
        {{Mit Zeitstempel}        {HISTTIMEFORMAT="%F %T " history}}
    }}
    {title "Sicherheit" type table mono 1 content {
        {{Einmal nicht speichern} { Befehl mit fuehrendem Leerzeichen starten}}
        {{Letzte Zeile loeschen}  {history -d $(history 1 | awk '{print $1}')}}
        {{Passwort versehentlich} {history | grep geheim; history -d NUMMER; history -w}}
        {{Session privat}         {unset HISTFILE}}
        {{Komplette Datei sichern} {cp ~/.bash_history ~/.bash_history.backup}}
        {{Komplette Datei leeren} {> ~/.bash_history}}
    }}
    {title "Typische Fallen" type hint content {
        {Bang-Expansion wird vor der Ausfuehrung ersetzt. Mit :p zuerst pruefen, wenn unsicher.}
        {Mehrere Terminals ueberschreiben sich ohne histappend oder geeigneten PROMPT_COMMAND leichter.}
        {Fuehrendes Leerzeichen funktioniert nur mit HISTCONTROL=ignorespace oder ignoreboth.}
        {Skripte nutzen normalerweise keine interaktive History und keine Bang-Expansion.}
    }}
}
