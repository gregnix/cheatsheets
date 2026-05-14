title    "variable — Namespace & TclOO -- Cheat Sheet"
subtitle "namespace variable; TclOO Sichtbarkeit, Vererbung, classvariable"
sections {
    {title "variable im Namespace" type table mono 0 content {
        {{Form}              {namespace eval ns { variable name ?value? … }}  1}
        {{Bedeutung}         {legt Variablen im Namespace an; optional Initialwert}}
        {{in proc}           {in ns-Proc: variable x — bindet die Namespace-Variable}}
        {{Zugriff}           {von außen: ::ns::name}}
    }}
    {title "TclOO — Class-Level variable" type table mono 0 content {
        {{Deklaration}       {im class body: variable x y — Slots im Objekt-NS}  1}
        {{constructor}       {set x … — typisch ohne extra variable-Zeile}}
        {{eigene Methods}    {in derselben Klasse: meist automatisch sichtbar}}
        {{Objekt-NS}         {self namespace — dort liegen die Instanzwerte}}
    }}
    {title "TclOO — Vererbung (wichtig)" type table mono 0 content {
        {{Parent-Var}        {im Parent mit variable deklariert}}
        {{Child-Method}      {in Unterklasse: NICHT automatisch sichtbar}}
        {{Loesung}           {in Child-Method: eigene variable-Deklaration (Sichtbarkeit wird nicht vererbt)}  1}
        {{Grund}             {Sichtbarkeit nur für Methoden derselben Klasse}}
    }}
    {title "TclOO — variable vs my variable" type table mono 0 content {
        {{im method body}    {variable x: Sichtbarkeit der Klassen-deklarierten Variable; my variable x: deklariert eine Instanz-Variable fuer DIESES Objekt. Bei Klassen-Variable sind sie aequivalent, bei dynamischen Objekt-Vars unterscheiden sie sich}  1}
        {{my}                {my method — anderer Kontext; nicht mit variable verwechseln}}
        {{Konstruktor}       {beides möglich; Class-Level variable reicht oft}}
    }}
    {title "Sichtbarkeit — Kurzüberblick" type table mono 0 content {
        {{Class-Level}       {Deklaration im class body}}
        {{constructor}       {Variable dort typisch direkt setzbar}}
        {{Methoden gleiche Klasse} {automatisch sichtbar (eigene Methods)}}
        {{Methoden Subklasse} {variable … explizit nötig für geerbte Namen}}
    }}
    {title "TclOO — Klassenvariable (geteilt)" type table mono 0 content {
        {{classvariable}     {alle Instanzen teilen einen Wert — wenn vom Tcl/TclOO unterstützt}  1}
        {{Tcl-Version}       {classvariable ggf. erst Tcl 8.7+ / neueres TclOO — Doku prüfen}}
        {{Workaround}        {gemeinsamer State im Klassen-Objekt-Namespace oder Singleton}}
    }}
    {title "Namenskollision" type table mono 0 content {
        {{Parent+Child}      {gleicher Slot-Name in superclass/subclass — Vorsicht}}
        {{Best practice}     {eindeutige Namen z. B. base_data / child_data}}
        {{privat}            {Konvention _name für interne Slots}}
    }}
    {title "Namespace vs OO — Überblick" type table mono 0 content {
        {{::ns v}            {ein Wert pro Namespace (nicht pro Objekt)}}
        {{OO Instanz}        {variable im class body — ein Wert pro Objekt}}
        {{OO Klasse}         {classvariable — ein geteilter Wert (wenn verfügbar)}}
    }}
    {title "Beispiele Namespace" type code content {
        {namespace eval cfg { variable debug 0 }}
        {namespace eval cfg { proc toggle {} { variable debug; set debug [expr {!$debug}] }}}
    }}
    {title "Beispiele TclOO" type code content {
        {oo::class create C { variable n; constructor {} { set n 0 }; method get {} { return $n }}}
        {oo::class create P { variable v; method read {} { set v }}}
        {oo::class create Ch { superclass P; method childRead {} { variable v; return $v }}}
    }}
    {title "Vertiefung & Quelle" type hint content {
        {Ausführlich (Vererbung, Tabelle, Checkliste): pdf/00zusatz/knownhow-fertig-034/de/knownhow-fertig-033/tcloo-variable-sichtbarkeit.md}
        {Namespace im Detail: 00zusatz/deutschman-2.5.1/doc-with-tests/doc/TclTk/variable.md}
    }}
    {title "Hinweise" type list content {
        {namespace: global nur für ::; variable bezieht sich auf den aktuellen Namespace in namespace eval.}
        {TclOO: oo::define … variable — Slot-Mechanik; Arrays und private Slots siehe Manpage oo::define(n).}
        {Die erste Problem-Skizze in älteren Notizen kann von der tatsächlichen TclOO-Semantik abweichen — immer in der Ziel-Tcl-Version testen.}
    }}
}
