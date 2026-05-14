title    "tdbc::postgres -- Cheat Sheet"
subtitle "TDBC-Treiber fuer PostgreSQL -- libpq, SERIAL, RETURNING"
sections {
    {title "Setup" type code content {
        {package require tdbc::postgres}
        {set db [tdbc::postgres::connection new -host localhost -port 5432 -database mydb -user gregor -password geheim]}
        {# Mit SSL}
        {set db [tdbc::postgres::connection new -host db.example.com -database prod -user app -password $pw -sslmode require]}
    }}
    {title "Verbindungs-Optionen" type table mono 1 content {
        {{-host}             {DB-Host (default localhost)}}
        {{-port}             {Port (default 5432)}}
        {{-database / -db}   {Datenbankname}}
        {{-user}             {Login-Name}}
        {{-password}         {Passwort}}
        {{-options}          {libpq-Optionen-String}}
        {{-tty}              {Output-TTY (selten)}}
        {{-sslmode}          {disable | allow | prefer | require | verify-ca | verify-full}}
        {{-service}          {pg_service.conf-Eintrag}}
    }}
    {title "Standard-Workflow" type code content {
        {# WICHTIG: Jedes execute liefert ein Resultset -- auch bei INSERT. Immer schliessen.}
        {set s [$db prepare "INSERT INTO users (name, age) VALUES (:n, :a)"]}
        {set rs [$s execute [list n Alice a 30]]; $rs close}
        {$s close}
        {set q [$db prepare "SELECT id, name FROM users WHERE age > :min"]}
        {set rs [$q execute [list min 20]]}
        "$rs foreach row { puts \"[dict get $row id]: [dict get $row name]\" }"
        {$rs close; $q close}
    }}
    {title "SERIAL + RETURNING" type code content {
        {# SERIAL erzeugt automatisch Sequence + DEFAULT}
        {$db allrows "CREATE TABLE t (id SERIAL PRIMARY KEY, v TEXT)"}
        {# RETURNING liefert eingefuegte ID DIREKT}
        {set s [$db prepare "INSERT INTO t (v) VALUES (:v) RETURNING id"]}
        {set rs [$s execute [list v hallo]]}
        {$rs nextrow row}
        {set neueId [dict get $row id]}
        {puts "neue ID: $neueId"}
        {$rs close; $s close   ;# beides schliessen, sonst Leak}
    }}
    {title "Postgres-Datentypen" type table mono 1 content {
        {{INTEGER / BIGINT}  {paramtype int / bigint}}
        {{REAL / DOUBLE}     {paramtype real / double}}
        {{TEXT / VARCHAR(N)} {paramtype text / varchar}}
        {{BOOLEAN}           {paramtype boolean  -- Tcl t/f oder 1/0}}
        {{TIMESTAMP / DATE}  {paramtype timestamp / date  -- ISO-String}}
        {{JSON / JSONB}      {paramtype text  -- als JSON-String uebergeben}}
        {{UUID}              {paramtype varchar  -- Tcl-String "xxxx-xxxx-..."}}
        {{Arrays}            {Postgres-spezifisch -- als Text wie "{1,2,3}"}}
    }}
    {title "Schema-Migrationen" type code content {
        {# Postgres unterstuetzt DDL in Transaktionen}
        "$db transaction {"
        {    $db allrows "ALTER TABLE users ADD COLUMN email TEXT"}
        {    $db allrows "CREATE INDEX idx_users_email ON users(email)"}
        "}"
        {# Bei Fehler: alles rollback, kein Teil-Schema}
    }}
    {title "Vorbereitete Statements + Performance" type code content {
        {# Postgres cached Plan -- nutzt es bei haeufiger Wiederverwendung}
        {set s [$db prepare "SELECT * FROM users WHERE city = :c"]}
        "foreach city {Berlin Hamburg Muenchen} {"
        {    set rs [$s execute [list c $city]]}
        {    set n 0; $rs foreach r { incr n }   ;# rowcount nach SELECT NICHT zuverlaessig, lieber zaehlen}
        {    puts "$n in $city"}
        {    $rs close}
        "}"
        {$s close}
    }}
    {title "Listen / Notify (Push)" type code content {
        {# LISTEN + Notification-Queue (Tcl-seitig pollen)}
        {$db allrows "LISTEN channelName"}
        {# Polling per fileevent ist NICHT direkt unterstuetzt -- }
        {# Workaround: pgnotify aus tcllib oder eigenes after-loop}
        {# Sender:}
        {$db allrows "NOTIFY channelName, 'payload'"}
    }}
    {title "Beispiel: Migration mit Schluesseln" type code content {
        "set ddl {"
        {    CREATE TABLE IF NOT EXISTS orders (}
        {        id    SERIAL PRIMARY KEY,}
        {        cust  INT NOT NULL REFERENCES customers(id),}
        {        total NUMERIC(10,2),}
        {        ts    TIMESTAMP DEFAULT now()}
        {    )}
        "}"
        {$db allrows $ddl}
    }}
    {title "Stolperfallen" type hint content {
        {Bind-Parameter heissen :name -- nicht $1 wie in pure libpq.}
        {NUMERIC fuer Geldbetraege -- KEIN REAL/DOUBLE (Floating-Rundung in Finanzkontext).}
        {RETURNING ist Postgres-spezifisch -- nicht portable zu MySQL/SQLite.}
        {Connection-Pool: tdbc::postgres oeffnet PRO connection new eine TCP-Verbindung. Fuer Pool: Wrapper schreiben.}
        {LISTEN/NOTIFY blockt nicht -- Notifications kommen nur bei Queries. Polling-Loop noetig.}
        {execute liefert IMMER ein Resultset (auch bei INSERT/UPDATE) -- $rs close oder $db allrows verwenden, sonst Statement-Leak.}
        {-sslmode Default ist "prefer" -- fuer Produktion explizit "require" oder hoeher setzen.}
    }}
}
