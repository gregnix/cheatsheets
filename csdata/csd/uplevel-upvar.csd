title    "Tcl uplevel & upvar -- Cheat Sheet"
subtitle "Script und Variablen in anderen Stack-Ebenen"
sections {
    {title "uplevel — Syntax" type table mono 1 content {
        {{Form}              {uplevel ?level? script}}
        {{Form Liste}        {uplevel ?level? arg ?arg …? — Wörter zu einem Script}}
        {{Rückgabe}          {Ergebnis des zuletzt ausgewerteten Befehls im uplevel-Script}  0}
    }}
    {title "uplevel — level" type table mono 0 content {
        {{ohne level}        {entspricht 1 — im direkten Aufrufer ausführen}}
        {{#0}                {globale Ebene ::}}
        {{0}                 {aktuelle Ebene — wie eval im gleichen Scope}}
        {{2}                 {zwei Ebenen höher}}
    }}
    {title "upvar — Syntax" type table mono 0 content {
        {{Form}              {upvar ?level? otherVar myVar ?otherVar myVar …?}  1}
        {{Effekt}            {myVar zeigt auf dieselbe Speicherzelle wie otherVar}}
        {{Kontext}           {upvar 1 braucht einen Aufrufer; upvar #0 / 0 geht auch auf Top-Level}}
        {{Arrays}            {otherVar = Arrayname; Zugriff myVar(index) nach upvar}}
    }}
    {title "upvar — level" type table mono 0 content {
        {{ohne level}        {entspricht 1 — Variable im direkten Aufrufer}}
        {{#0}                {globaler Namespace ::}}
        {{1}                 {ein Frame höher (wie Default)}}
        {{2}                 {zwei Frames höher — usw.}}
    }}
    {title "Zusammenspiel" type table mono 0 content {
        {{gleiche Ebene}     {uplevel 1 und upvar 1 beziehen sich auf denselben Aufrufer}}
        {{info level}        {Tiefe prüfen bevor uplevel mit hohem level}}
        {{Namens-API}        {proc nimmt Variablennamen — upvar verbindet}}
    }}
    {title "uplevel vs eval" type table mono 0 content {
        {{uplevel}           {führt im Aufrufer (oder angegebener Ebene) aus}}
        {{eval}              {führt im aktuellen Scope aus}}
        {{namespace eval}    {anderes Konzept: Namespace statt Stack-Ebene}}
    }}
    {title "upvar vs global" type table mono 0 content {
        {{global}            {global x — bindet ::x in proc}}
        {{upvar}             {beliebige Ebene und Namen; flexibler}}
        {{Namespace}         {upvar #0 ns::v loc — aus anderem Namespace}}
    }}
    {title "Sicher (uplevel)" type table mono 0 content {
        {{list}              {uplevel [list set $n $v] — keine doppelte Substitution}  1}
        {{catch}             {catch { uplevel … } err}}
    }}
    {title "Beispiele uplevel" type code content {
        {proc setCaller {name val} { uplevel [list set $name $val] }}
        {setCaller foo 42}
        {uplevel #0 { set ::g 0 }}
        {uplevel 1 [list set $varName $value]}
    }}
    {title "Beispiele upvar" type code content {
        {proc inc {varName} { upvar $varName v; incr v }}
        {inc ::counter}
        {proc show {arrName} { upvar 1 $arrName a; parray a }}
        {# Namespace-Variable holen -- upvar #0 mit voll-qualifiziertem Namen}
        {namespace eval ::demo { variable n 0 }}
        {proc ::demo::add {} { upvar #0 ::demo::n x; incr x }}
        {# Oder klarer: variable im Proc-Body}
        {proc ::demo::add2 {} { variable n; incr n }}
    }}
    {title "Typische Fehler" type hint content {
        {uplevel: Script im Ziel-Scope parsen — variable Teile mit list bauen, nicht blind quoten.}
        {upvar 1 auf Top-Level scheitert; upvar #0 und upvar 0 gehen. Namenskollision wenn myVar schon Array ist.}
    }}
    {title "Hinweise" type list content {
        {trace + uplevel: Endlosschleifen möglich — wer triggert wen?}
        {upvar: otherVar ist ein Name-String; vollqualifizierte Namen (::ns::v) reduzieren Missverständnisse.}
    }}
}
