title    "Tcl namespace -- Cheat Sheet"
subtitle "namespace eval, export/import, ensemble, Aufloesung"
sections {
    {title "Grundlagen" type table mono 1 content {
        {{Erzeugen}          {namespace eval ns { ... }}  1}
        {{Verschachteln}     {namespace eval a::b { ... }}  1}
        {{Aktueller NS}      {namespace current  ;# -> ::a::b}  1}
        {{Variable im NS}    {variable name ?value?}  1}
        {{Befehl im NS}      {proc name {args} { ... }}  1}
        {{Globaler NS}       {::}  1}
    }}
    {title "Absolute vs. relative Namen" type table mono 1 content {
        {{Absolut}           {::app::foo  -- immer eindeutig}}
        {{Relativ}           {foo  -- abhaengig vom Kontext}}
        {{Aufloesung}        {erst aktueller NS, dann global :: -- KEINE Kette wie Python}}
        {{Tipp}              {in Bibliotheken vollqualifiziert -- weniger Ueberraschungen}}
    }}
    {title "Export / Import" type code content {
        "namespace eval app {"
        {    namespace export pubA pubB}
        {    proc pubA {} { ... }}
        {    proc pubB {} { ... }}
        {    proc _hidden {} { ... }   ;# nicht exportiert}
        "}"
        {namespace import app::*       ;# alle exportierten}
        {namespace import app::pubA    ;# nur einer}
        {namespace forget app::*       ;# wieder loesen}
    }}
    {title "Namespace-Befehle" type table mono 1 content {
        {{namespace which}    {namespace which -command myCmd}}
        {{namespace tail}     {namespace tail ::a::b::c -> c}}
        {{namespace qualifiers} {namespace qualifiers ::a::b::c -> ::a::b}}
        {{namespace exists}   {namespace exists ::app}}
        {{namespace delete}   {namespace delete ::app}}
        {{namespace path}     {namespace path {::tcl::mathfunc ...}}}
        {{namespace inscope}  {namespace inscope ns script}}
    }}
    {title "Namespace-Variable in proc" type code content {
        "namespace eval app {"
        {    variable counter 0}
        "    proc tick {} {"
        {        variable counter      ;# bindet ::app::counter}
        {        incr counter}
        "    }"
        "}"
        {puts $::app::counter   ;# vollqualifiziert von aussen}
    }}
    {title "Ensemble (Kommando-Familie)" type code content {
        "namespace eval counter {"
        {    namespace export increment get reset}
        {    namespace ensemble create}
        {    proc increment {} { variable n; incr n }}
        {    proc get {} { variable n; return $n }}
        {    proc reset {} { variable n; set n 0 }}
        "}"
        {counter increment      ;# wie counter::increment}
        {counter get}
        {counter reset}
    }}
    {title "Ensemble mit -map" type code content {
        "namespace eval app {"
        "    namespace ensemble create -map {"
        {        start ::app::startup}
        {        stop  ::app::shutdown}
        {        info  ::app::queryInfo}
        "    }"
        "}"
        {app start; app info}
    }}
    {title "Stolperfallen" type hint content {
        {variable in proc ohne vorherige Deklaration im NS-Body ERZEUGT die NS-Variable -- explizite Deklaration im NS-Body ist Best Practice fuer Klarheit.}
        {global x in proc bezieht :: -- in Namespace-Kontext NICHT den eigenen NS. Stattdessen variable.}
        {namespace import ist statisch -- spaetere export-Aenderungen wirken nicht zurueck.}
        {Default-Ensemble ohne -map: Subbefehle muessen exportiert sein. Mit -map reicht der Map-Eintrag.}
    }}
}
