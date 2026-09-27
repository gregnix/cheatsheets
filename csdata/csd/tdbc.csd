title    "Tcl TDBC -- Cheat Sheet"
subtitle "Tcl Database Connectivity: Connection, Statement, Resultset"
sections {
    {title "Treiber" type table mono 1 content {
        {{tdbc::sqlite3}     {SQLite -- Paket tdbc::sqlite3 (nicht immer im Tcl-Core)}}
        {{tdbc::postgres}    {PostgreSQL -- libpq}}
        {{tdbc::mysql}       {MySQL/MariaDB -- separat}}
        {{tdbc::odbc}        {ODBC -- Windows / Cross-DB}}
        {{Hinweis Oracle}    {oratcl direkt -- es gibt kein tdbc::oratcl}}
    }}
    {title "Verbindung -- SQLite" type code content {
        {package require tdbc::sqlite3}
        {# Datei}
        {set db [tdbc::sqlite3::connection new "app.db"]}
        {# In-Memory}
        {set db [tdbc::sqlite3::connection new ":memory:"]}
        {# Benannt}
        {tdbc::sqlite3::connection create db "app.db"}
    }}
    {title "Verbindung -- PostgreSQL" type code content {
        {package require tdbc::postgres}
        {set db [tdbc::postgres::connection new -host localhost -port 5432 -database mydb -user gregor -password geheim]}
    }}
    {title "Verbindung -- MySQL" type code content {
        {package require tdbc::mysql}
        {set db [tdbc::mysql::connection new -host localhost -port 3306 -database mydb -user gregor -password geheim]}
    }}
    {title "Statements -- prepared" type code content {
        {# IMMER prepared statements -- nie String-Konkatenation}
        {set stmt [$db prepare "SELECT * FROM users WHERE id = :id"]}
        {set rs [$stmt execute [list id 42]]}
        "while {[$rs nextrow row]} {"
        {    puts "User: [dict get $row name]"}
        "}"
        {$rs close; $stmt close}
    }}
    {title "Statement-API" type table mono 1 content {
        {{prepare}           {set s [$db prepare $sql]}}
        {{execute}           {set rs [$s execute ?DICT?]}}
        {{paramtype}         {$s paramtype name int}}
        {{params}             {$s params  -- Param-Liste mit Typen}}
        {{close}              {$s close}}
    }}
    {title "Resultset-API" type table mono 1 content {
        {{nextrow}           {$rs nextrow rowVar  ;# in Dict-Form}}
        {{nextrow -as lists} {$rs nextrow -as lists rowVar  ;# als Liste}}
        {{columns}           {$rs columns  -- Spaltennamen}}
        {{rowcount}          {$rs rowcount  -- Anzahl Rows affected (INSERT/UPDATE/DELETE); bei SELECT meist -1 oder undefined}}
        {{foreach}           {$rs foreach row { ... }}}
        {{allrows}           {$rs allrows ?-as dicts|lists?}}
        {{close}              {$rs close}}
    }}
    {title "Foreach-Idiom" type code content {
        {set rs [$stmt execute]}
        "$rs foreach row {"
        {    puts "id=[dict get $row id] name=[dict get $row name]"}
        "}"
        {$rs close}
    }}
    {title "Transaktionen" type code content {
        {# Manuell -- execute liefert IMMER Resultset, auch bei INSERT/UPDATE!}
        {$db begintransaction}
        "if {[catch {"
        {    set rs [$stmt execute [list id 1 name Alice]]; $rs close}
        {    set rs [$stmt execute [list id 2 name Bob]];   $rs close}
        "} err]} {"
        {    $db rollback; error $err}
        "} else {"
        {    $db commit}
        "}"
        {# Komfort: $db transaction { ... } -- automatisch commit/rollback}
        "$db transaction {"
        {    set rs [$stmt execute [list id 1 name Alice]]; $rs close}
        {    set rs [$stmt execute [list id 2 name Bob]];   $rs close}
        "}"
    }}
    {title "Lifecycle" type table mono 1 content {
        {{Connection}        {$db close  -- WICHTIG: vor App-Ende}}
        {{Statement}         {$stmt close  -- explizit, nicht GC}}
        {{Resultset}         {$rs close  -- pro Query schliessen}}
        {{Cursor-Order}      {Resultset zuerst, dann Statement, dann Connection}}
    }}
    {title "Stolperfallen" type hint content {
        {NIE String-Konkatenation fuer SQL -- IMMER prepared statements (SQL-Injection!).}
        {Resultsets MUESSEN explizit geschlossen werden -- sonst Memory-Leak und blockierte Connections.}
        {Datentypen via paramtype: tdbc kennt int / double / varchar / blob / timestamp -- DB-Treiber konvertiert.}
        {SQLite :memory: ist pro Connection privat -- mehrere Connections sehen sich nicht.}
        {Oracle: oratcl direkt -- Paket tdbc::oratcl existiert nicht.}
    }}
}
