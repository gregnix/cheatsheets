title    "Tcl interp -- Cheat Sheet"
subtitle "Child-Interpreter, Safe-Mode, Aliases, Hidden Commands"
sections {
    {title "Grundlagen" type table mono 1 content {
        {{erzeugen}          {set ip [interp create]}  1}
        {{benannt}           {interp create child}  1}
        {{safe}              {interp create -safe ip}  1}
        {{exists}            {interp exists $ip}  1}
        {{loeschen}          {interp delete $ip}  1}
        {{kinder}            {interp children  ;# 8.6: Synonym interp slaves}  1}
        {{eval}              {interp eval $ip script}  1}
        {{Kurzform}          {$ip eval script}  1}
    }}
    {title "Variablen austauschen" type code content {
        {# Vom Master ins Kind setzen}
        {$ip eval [list set name "Alice"]}
        {# Wert vom Kind zurueckholen}
        {set wert [$ip eval {set someVar}]}
        {# upvar funktioniert NICHT zwischen Interpretern -- Werte explizit transportieren}
    }}
    {title "Aliase" type table mono 1 content {
        {{erstellen}         {$ip alias myCmd ::masterProc}  1}
        {{mit Args}          {$ip alias myCmd ::masterProc -prefix arg}  1}
        {{auflisten}         {$ip aliases}  1}
        {{entfernen}         {$ip alias myCmd {}}  1}
        {{Bedeutung}         {Aufruf von myCmd im Kind ruft masterProc im Master}}
    }}
    {title "Beispiel: Alias als Bridge" type code content {
        {# Im Master: kontrollierte API-Funktion}
        "proc safeRead {path} {"
        {    if {![string match /tmp/* $path]} { error "denied" }}
        {    set f [open $path]; set d [read $f]; close $f}
        {    return $d}
        "}"
        {# Kind-Interp bekommt Zugriff nur auf safeRead}
        {set ip [interp create -safe]}
        {$ip alias open ::safeRead}
        {$ip eval { open /tmp/foo.txt }}
    }}
    {title "Safe Interpreter" type table mono 1 content {
        {{erzeugen}          {interp create -safe ip}  1}
        {{Beschraenkungen}   {kein open / exec / source / load / cd / pwd / file / glob / socket}}
        {{verfuegbar}        {puts (auf stdout/stderr), set, expr, control flow}}
        {{aufweichen}        {via Aliase: $ip alias open ::sandboxedOpen}}
        {{loaders}           {interp invokehidden ip source -- versteckte Cmds}}
    }}
    {title "Hidden Commands" type table mono 1 content {
        {{verstecken}        {interp hide ip cmdName}  1}
        {{aufdecken}         {interp expose ip cmdName}  1}
        {{aufrufen}          {interp invokehidden ip cmdName ?args?}  1}
        {{liste}             {interp hidden ip}  1}
    }}
    {title "Resource-Limits" type code content {
        {# Rekursionstiefe}
        {interp recursionlimit $ip 50}
        {# Befehlszahl-Limit}
        {interp limit $ip command -value 1000 -granularity 5 -command [list onLimit $ip]}
        {# Zeit-Limit (Sekunden seit Epoch)}
        {set deadline [clock add [clock seconds] 5 seconds]}
        {interp limit $ip time -seconds $deadline}
    }}
    {title "Wahl-Hilfe" type table mono 0 content {
        {{Plugin-System}     {safe interp + Aliase: kontrollierte API-Oberflaeche}}
        {{Sandboxing}        {-safe + Resource-Limits + Hidden Commands}}
        {{Test-Isolation}    {fresh interp pro Testlauf -- kein State-Leak}}
        {{REPL/Shell}        {child interp + uplevel #0 fuer Top-Level-Eval}}
        {{Multi-Tenant}      {pro Tenant ein interp -- isolierter State}}
    }}
    {title "Stolperfallen" type hint content {
        {Variablen werden NICHT geteilt -- jedes interp hat eigenen Scope. Werte explizit transferieren.}
        {file/exec/socket sind in -safe geblockt -- Aliase noetig wenn IO erlaubt sein soll.}
        {interp delete bricht laufende Operationen sofort ab -- catch um eval-Aufrufe legen.}
        {recursionlimit hochsetzen ohne C-Stack-Pruefung kann den Prozess crashen.}
        {children/parent sind die modernen Namen; in Tcl 8.6 schon Synonyme (slaves/master). Tcl-9-Doku verwendet children.}
    }}
}
