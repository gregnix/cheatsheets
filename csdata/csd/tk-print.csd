title    "Tcl/Tk Print Stack -- Cheat Sheet"
subtitle "tk print (9.0) -- tkprintcompat (8.6) -- printlib (PDF+Drucker)"
sections {
    {title "Drei Wege zum Drucker" type table mono 0 content {
        {{Weg A}             {tk print: Widget direkt drucken (Tk 9.0)}}
        {{Weg B}             {pdf4tcl + printlib: PDF erzeugen, dann drucken}}
        {{Weg C}             {canvas postscript + Ghostscript (Legacy)}}
    }}
    {title "tk print -- Tk 9.0+ Syntax" type table mono 1 content {
        {{Aufruf}            {tk print $widget   ;# nur Canvas oder Text}}
        {{Canvas}            {tk print .c}}
        {{Text}              {tk print .t}}
        {{Dialog}            {oeffnet System-Druckdialog automatisch}  0}
        {{Quelle}            {library/print.tcl + Plattform-Adapter}  0}
    }}
    {title "Plattform-Adapter" type table mono 0 content {
        {{Linux/X11}         {unix/tkUnixPrint.c -- CUPS-Bruecke}}
        {{Windows}           {win/tkWinGDI.c -- GDI-API + Print-Dialog}}
        {{macOS}             {macosx/tkMacOSXPrint.c -- Cocoa NSPrintInfo}}
    }}
    {title "tkprintcompat 0.3 -- Backport fuer Tk 8.6" type table mono 0 content {
        {{Aufruf}            {identisch zu Tk 9: tk print .c}}
        {{Repo}              {github.com/gregnix/tkprintcompat}}
        {{Min Tk}            {8.6 -- nutzt printer/gdi-Pakete}}
        {{Quellen}           {newtcl8790.tcl + print.tcl + print-8.6erw.tcl}}
        {{Stand}             {Tk 9.0.3-Original als Referenz}}
    }}
    {title "printlib 0.1 -- Universal Print Layer" type table mono 0 content {
        {{Repo}              {github.com/gregnix/printlib}}
        {{Backend pdftocairo} {Vector via Cairo Win32 Backend (poppler 25.12+)}}
        {{Backend SumatraPDF} {Bitmap-Fallback (Win)}}
        {{Drucker-Liste}     {ueber package require registry (kein twapi)}}
        {{Optionen}          {-printer -source -duplex -paper -scale -pages -copies}}
        {{Silent-Mode}       {-silent 1 (kein Druckdialog)}}
    }}
    {title "tk print Beispiel" type code content {
        {package require Tk}
        {canvas .c -width 400 -height 300 -bg white}
        {.c create text 200 150 -text "Hallo" -font {Helvetica 24}}
        {.c create rectangle 50 50 350 250 -outline blue -width 2}
        {pack .c}
        {tk print .c   ;# oeffnet System-Druckdialog}
    }}
    {title "tkprintcompat Beispiel (Tk 8.6)" type code content {
        {package require Tk 8.6-}
        {package require tkprintcompat 0.3}
        {tk print .c   ;# gleiche API wie Tk 9}
    }}
    {title "printlib Beispiel" type code content {
        {package require printlib 0.1}
        {set printers [printlib::list_printers]}
        {set default  [printlib::default_printer]}
        {printlib::print myfile.pdf -printer $default -copies 2}
        {printlib::print my.pdf -duplex long -pages 1-3 -silent 1}
    }}
    {title "Drucker-Capabilities (Win)" type code content {
        {# SumatraPDF -enum-printers ruft DeviceCapabilities() direkt}
        {exec SumatraPDF -enum-printers}
        {# Optional via twapi (twapi_printer):}
        {package require twapi_printer}
        {twapi::enumerate_printers}
        {# Default: Dict-Eintrag -default 1, nicht get_default_printer}
    }}
    {title "Legacy: canvas postscript + ps2pdf" type code content {
        {.c postscript -file out.ps -pagewidth 210m -pageheight 297m}
        {exec ps2pdf out.ps out.pdf}
        {# Auf Win: gswin64c.exe -dNOPAUSE -dBATCH -sDEVICE=pdfwrite ...}
    }}
    {title "Wahl-Hilfe" type table mono 0 content {
        {{Tk 9.0+}           {Weg A: tk print $widget}}
        {{Tk 8.6 + Backport} {Weg A: tkprintcompat 0.3}}
        {{PDF noetig}        {Weg B: pdf4tcl, dann printlib}}
        {{Etiketten/QL/PT}   {Weg B mit -paper WxHmm}}
        {{Vector Win-Print}  {printlib mit Backend pdftocairo (Cairo)}}
        {{Legacy/Portable}   {Weg C: postscript + Ghostscript}}
    }}
    {title "Stolperfallen" type hint content {
        {tk print existiert in Tk 8.6 NICHT -- ohne tkprintcompat: canvas postscript oder printer/gdi-Pakete.}
        {Win-Druckerlisten: Registry funktioniert ohne twapi; Capabilities (Schaechte) brauchen twapi oder SumatraPDF -enum-printers.}
        {pdftocairo unter 25.12: Cairo Win32 Backend liefert Vector-Qualitaet; davor Bitmap-Print.}
        {Quellbaum: library/print.tcl + tkUnixPrint.c / tkWinGDI.c / tkMacOSXPrint.c. Siehe tk_print_poster_v2.pdf.}
    }}
}
