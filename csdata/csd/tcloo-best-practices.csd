title    "TclOO Best Practices -- Cheat Sheet"
subtitle "Pitfalls, Pattern, Debugging -- ergaenzt tcloo.csd"
sections {
    {title "Variable: Klassen-Deklaration ist genug" type table mono 0 content {
        {{Regel}              {variable im class-Body macht die Variable in ALLEN Methoden, constructor und destructor der Klasse automatisch sichtbar}}
        {{Quelle}             {Tcl-8.6-Doku zu oo::define variable: "arranges for each of the named variables to be automatically made available in the methods, constructor and destructor"}}
        {{Subklassen}         {Subklassen-Methoden brauchen EIGENE variable-Deklaration (Sichtbarkeit wird nicht vererbt)}}
        {{variable in Methode} {Nur noetig wenn nicht auf Klassen-Ebene deklariert -- redundant wenn schon im class-Body}}
    }}
    {title "Variable: das Standard-Idiom" type code content {
        "oo::class create Counter {"
        {    variable n          ;# einmal hier -- reicht!}
        "    constructor {} {"
        {        set n 0          ;# kein zweites 'variable n' noetig}
        "    }"
        "    method incr {} {"
        {        ::incr n         ;# n ist hier automatisch sichtbar}
        "    }"
        "    method get {} {"
        {        return $n        ;# auch hier sichtbar}
        "    }"
        "}"
    }}
    {title "Class-Level vs. Method-Level" type table mono 0 content {
        {{class variable}     {variable im class-Body -- pro INSTANZ ein Slot, in allen Methoden sichtbar}}
        {{method variable}    {variable in Methode -- macht Variable nur dort sichtbar, falls nicht class-Level}}
        {{shared (statisch)}  {namespace eval ClassName::vars { variable g 0 } -- Workaround fuer Klassen-Variable}}
        {{Tcl 9}              {Klassen-Variable ist instance-variable -- KEIN static; pro Klasse Namespace fuer "shared state"}}
    }}
    {title "Subklasse: braucht eigene Deklaration" type code content {
        "oo::class create Base {"
        {    variable id}
        {    constructor {n} { set id $n }    ;# id in Base sichtbar}
        "}"
        "oo::class create Derived {"
        {    superclass Base}
        {    variable id name    ;# Sichtbarkeit nicht vererbt -- hier neu}
        "    constructor {n nm} {"
        {        next $n          ;# 1. Base-Constructor}
        {        set name $nm}
        "    }"
        "}"
    }}
    {title "Doppelte class create" type code content {
        {# Falle: zweite class create FEHLT -- command already exists}
        {oo::class create Foo { variable x }}
        {# oo::class create Foo { method y {} {} }  ;# Fehler, kein stilles Reset}
        {# Best Practice: oo::class create + oo::define}
        {oo::class create Foo { variable x }}
        "oo::define Foo method y {} {"
        {    return $x}
        "}"
    }}
    {title "Diagnose: Instanz- und Klassen-Vars" type code content {
        "oo::class create Bar {"
        {    variable counter}
        {    constructor {} { set counter 0 }}
        "    method tick {} {"
        {        ::incr counter}
        "    }"
        "}"
        {# Diagnose-Befehle:}
        {info object vars $obj      ;# listet Instanz-Variablen}
        {info class variable Bar    ;# listet deklarierte Klassen-Vars}
    }}
    {title "Methoden-Ueberladung mit next" type code content {
        "oo::class create Animal {"
        {    method speak {} { return "..." }}
        "}"
        "oo::class create Dog {"
        {    superclass Animal}
        "    method speak {} {"
        {        set base [next]    ;# Parent's speak}
        {        return "$base wuff!"}
        "    }"
        "}"
        {[Dog new] speak     ;# "... wuff!"}
    }}
    {title "Private Methoden" type code content {
        {# Klassische Konvention -- Underscore-Prefix (alle Tcl 8.6+)}
        "oo::class create Service {"
        "    method query {sql} {"
        {        my _validate $sql}
        {        my _execute $sql}
        "    }"
        {    method _validate {sql} { ... }    ;# nur intern (Konvention)}
        {    method _execute {sql} { ... }}
        "}"
        {# Echte private Methoden in Tcl 8.7+/9:}
        "oo::define Service {"
        {    private method _validate {sql} { ... }}
        "}"
        {# private statt method -- NICHT von aussen aufrufbar}
    }}
    {title "self vs. my" type table mono 0 content {
        {{my CMD}            {ruft Methode des AKTUELLEN Objekts auf}}
        {{self}              {Name des Objekts (z.B. ::oo::Obj42)}}
        {{self class}        {Name der Klasse aus deren Sicht (vererbung-aware)}}
        {{self method}       {Name der gerade laufenden Methode}}
        {{self namespace}    {Objekt-Namespace}}
        {{Achtung}           {self != $obj -- $obj ist Kapsel, self ist intern}}
    }}
    {title "Destructor" type code content {
        "oo::class create Connection {"
        {    variable handle}
        "    constructor {} {"
        {        set handle [open ...]}
        "    }"
        "    destructor {"
        {        if {[info exists handle]} { catch {close $handle} }}
        "    }"
        "}"
        {# Wird bei rename obj "" / object destroy automatisch gerufen}
        {# Tk-Widgets: pro Lifetime EINEN destructor -- nicht doppelt}
    }}
    {title "Debugging" type table mono 1 content {
        {{Instanz-Vars}      {info object vars $obj}}
        {{Klassen-Vars}      {info class variables MyClass}}
        {{Methoden}          {info object methods $obj}}
        {{Class-Hierarchie}  {info class superclass C; info class subclasses C}}
        {{Mixins}            {info object mixins $obj}}
        {{isa}               {info object isa typeof $obj MyClass}}
        {{Forwards}          {info class methodtype C method -- object-lokal: info object methodtype $obj m}}
    }}
    {title "Checkliste neue Klasse" type list content {
        {1. variable im class-Body deklarieren -- reicht fuer alle eigenen Methoden.}
        {2. constructor mit ALLEN noetigen Args -- keine post-Init-Pflicht.}
        {3. Subklasse: variable IN DER SUBKLASSE neu deklarieren (Sichtbarkeit nicht vererbt).}
        {4. destructor wenn handles / files / Connections gehalten werden.}
        {5. Bei Vererbung: next im constructor nicht vergessen.}
        {6. Private Methoden mit _-Prefix oder oo::define ... private (8.7+).}
        {7. Tests: info object isa typeof $obj $klasse, info object vars zur Verifikation.}
    }}
    {title "Stolperfallen" type hint content {
        {Subklassen-Methode ohne variable-Deklaration -- erbt KEINE Sichtbarkeit der Parent-Variablen.}
        {oo::class create zweimal: Fehler "command already exists" -- kein stilles Reset.}
        {next nur in Methoden mit gleichem Namen wie superclass-Methode -- sonst Tcl-Fehler.}
        {self vs $self: $self existiert NICHT -- nur self ist der Befehl. self namespace fuer Reflection.}
        {oo::define nach Instanzierung: aendert NACHTRAEGLICH -- alle Instanzen sehen neue Methoden.}
    }}
}
