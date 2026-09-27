title    "Tcl zipfs -- Cheat Sheet"
subtitle "ZIP als virtuelles Dateisystem -- Tcl 9.0.4, nicht in 8.6.18"
sections {
    {title "Stand" type table mono 0 content {
        {{Tcl 8.6.18}        {kein Befehl zipfs, kein package zipfs}}
        {{Tcl 9.0.4}         {Core-Ensemble zipfs -- package require unnoetig}}
        {{Was}               {ZIP (STORE/DEFLATE) als VFS unter [zipfs root]}}
        {{Nicht}             {kein zip64, kein bzip2, keine starke Verschluesselung}}
        {{root}              {zipfs root  -- plattformabhaengig, hier //zipfs:/}}
    }}
    {title "Subcommands" type table mono 1 content {
        {{root}              {zipfs root}}
        {{mount}             {zipfs mount ?zipfile? ?mountpoint? ?password?}}
        {{mountdata}         {zipfs mountdata $bytes $mountpoint}}
        {{unmount}           {zipfs unmount $mountpoint}}
        {{exists}            {zipfs exists $path  -- nur gemountetes Zipfs, nicht disk}}
        {{list}              {zipfs list ?-glob|-regexp? ?pattern?}}
        {{find}              {zipfs find $dir  -- auch ausserhalb von Zipfs}}
        {{info}              {zipfs info $path  -- zip, uncomp, comp, offset}}
        {{canonical}         {zipfs canonical ?mountpoint? $filename}}
        {{mkzip}             {zipfs mkzip $out $indir ?$strip? ?$password?}}
        {{lmkzip}            {zipfs lmkzip $out $inlist ?$password?}}
        {{mkimg}             {zipfs mkimg $out $indir ?$strip? ?$password? ?$infile?}}
        {{lmkimg}            {zipfs lmkimg $out $inlist ?$password? ?$infile?}}
        {{mkkey}             {zipfs mkkey $password  -- verdunkelter Key fuer mkimg}}
    }}
    {title "mount" type table mono 1 content {
        {{ohne Args}         {Dict: Mountpunkt -> ZIP-Pfad}}
        {{ein Arg}           {ZIP-Pfad am Mountpunkt (Fehler wenn leer)}}
        {{ZIP + Punkt}       {mountet; Rueckgabe normalisierter Mountpunkt}}
        {{Mountpunkt}        {ohne Drive/UNC; mt oder /mt -> //[zipfs root]mt}}
        {{"" als Punkt}      {mountet auf [zipfs root]}}
        {{Password}          {optional; ohne Passwort mountet ZIP, open schlaegt mit decryption failed fehl}}
    }}
    {title "ZIP erzeugen und mounten" type code content {
        {set src [file normalize myApp]}
        {set zip myApp.zip}
        {zipfs mkzip $zip $src $src          ;# strip = indir: Namen ohne Aussendir}
        {set base [file join [zipfs root] myApp]}
        {zipfs mount $zip $base}
        {source [file join $base main.tcl]}
        {zipfs unmount $base}
    }}
    {title "lmkzip -- Dateiliste" type code content {
        {# Paare: Quelldatei, Name im Archiv}
        {zipfs lmkzip app.zip [list [file normalize app/main.tcl] main.tcl [file normalize app/lib.tcl] lib/lib.tcl]}
    }}
    {title "Passwort" type code content {
        {zipfs mkzip $zip $src $src secret}
        {set base [file join [zipfs root] myApp]}
        {zipfs mount $zip $base secret}
        {# ohne Password: mount kann gelingen, open/read: decryption failed}
        {# nur einfach, kein AES -- nicht fuer Geheimnisse}
    }}
    {title "mkimg -- tclsh mit angehaengtem ZIP" type table mono 0 content {
        {{Zweck}             {Kopie von tclsh/wish (oder $infile) + ZIP; main.tcl im Archiv-Root wird gesourced}}
        {{Aufruf}            {zipfs mkimg $out $indir $indir ?password? ?infile?}}
        {{Password}          {nicht leer: Key zwischen Image und ZIP, Inhalt geschuetzt}}
        {{Statisches tclsh}  {angehaengtes Core-Archiv vorher sichern, sonst geht es verloren}}
    }}
    {title "Lesen / Schreiben im Mount" type table mono 0 content {
        {{Lesen}             {open/source/load wie normale Dateien}}
        {{Schreiben}         {bestehende Dateien: nur im Speicher, nicht zurueck ins ZIP}}
        {{Neu anlegen}       {Datei/Verzeichnis: operation not supported}}
        {{exists}            {zipfs exists -- 0 fuer normale Disk-Pfade}}
        {{list}              {alle gemounteten Archive; / ist normales Zeichen im Pattern}}
        {{info}              {4 Werte: ZIP-Datei, Groesse, komprimiert, Offset}}
    }}
    {title "Stolperfallen" type hint content {
        {Nicht in 8.6.18. Auf 9.0.4 Core, kein package require zipfs.}
        {unmount mit offenen Dateien: filesystem is busy -- erst close.}
        {cd in den Mount ist Prozess-lokal und fuer natives OS-I/O unsichtbar.}
        {Pfade im Archiv immer case-sensitive, auch auf Windows.}
        {Syntax mit mehreren optionalen Args (strip/password/infile) gilt als unstabil.}
        {zipfs list -nocomplain gibt es nicht; Pattern mit Schraegstrichen schreiben.}
    }}
}
