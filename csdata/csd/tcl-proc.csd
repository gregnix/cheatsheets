title    "Tcl proc -- Cheat Sheet"
subtitle "Prozeduren — args, uplevel, namespace"
sections {
    {title "Syntax" type table mono 0 content {
        {{Form}              {proc name args body}  1}
        {{args}              {formale Parameter — Liste oder args für Rest}}
        {{body}              {wird im Namespace des proc ausgeführt}}
    }}
    {title "Parameter" type table mono 0 content {
        {{fix}               {proc p {a b} { … } — zwei Argumente}}
        {{args}              {proc p {args} { … } — Rest als Liste in args}}
        {{Default}           {proc p {{x 0}} { … } — optional mit Vorgabe}}
        {{mehrstufig}        {proc p {a {b ""}} { … }}}
    }}
    {title "Namensraum" type table mono 0 content {
        {{namespace}         {proc in namespace eval — vollqualifizierter Name}}
        {{current}           {namespace current beim Definieren}}
        {{rename}            {rename old new — proc umbenennen/löschen}}
    }}
    {title "Metadaten" type table mono 1 content {
        {{info args}         {info args procname — formale Parameter}}
        {{info body}         {info body procname — Quelltext}}
        {{info default}      {info default procname argName varName  -- Default in varName, 1 wenn vorhanden}}
    }}
    {title "Beispiele" type code content {
        {proc add {a b} { expr {$a + $b} }}
        {namespace eval ::demo { proc hello {} { puts hi } }}
        {rename ::demo::hello ""}
    }}
    {title "Hinweise" type list content {
        {apply/lambda: Alternative zu proc ohne globalen Namen — siehe apply-lambda-Cheat-Sheet.}
        {proc-Body ist ein String — list-Kontext bei variablen Teilen beachten.}
    }}
}
