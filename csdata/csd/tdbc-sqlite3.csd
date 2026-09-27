title    "tdbc::sqlite3 -- Cheat Sheet"
subtitle "TDBC-Treiber fuer SQLite3 -- Datei + Memory + FTS5 + Triggers"
sections {
    {title "Setup" type code content {
        {package require tdbc::sqlite3}
        {# Datei-DB (wird angelegt wenn fehlt)}
        {set db [tdbc::sqlite3::connection new app.db]}
        {# In-Memory (privat pro Connection)}
        {set db [tdbc::sqlite3::connection new :memory:]}
        {# Benannt}
        {tdbc::sqlite3::connection create db app.db}
    }}
    {title "Verbindungs-Optionen" type table mono 1 content {
        {{-encoding}         {nur utf-8 (SQLite immer Unicode)}}
        {{-isolation}        {readuncommitted | serializable}}
        {{-readonly}         {nur 0 -- 1 wird abgelehnt}}
        {{-timeout}          {ms  -- bei lock-Konflikt warten (busy-timeout)}}
        {{-keepcase}         {1: Namen wie in der DB, Default 0 = lowercase}}
    }}
    {title "Standard-Workflow" type code content {
        {# WICHTIG: Jedes execute liefert ein Resultset -- AUCH bei INSERT/UPDATE/DELETE.}
        {# Das Resultset muss IMMER geschlossen werden, sonst Leak.}
        {set stmt [$db prepare "INSERT INTO users (name, age) VALUES (:n, :a)"]}
        {set rs [$stmt execute [list n Alice a 30]]; $rs close}
        {set rs [$stmt execute [list n Bob   a 25]]; $rs close}
        {$stmt close}
        {set qry [$db prepare "SELECT * FROM users WHERE age > :min"]}
        {set rs  [$qry execute [list min 20]]}
        "$rs foreach row {"
        {    puts "[dict get $row name] = [dict get $row age]"}
        "}"
        {$rs close; $qry close}
    }}
    {title "Schema-Import via CLI" type code content {
        {# WICHTIG: Komplexes DDL (Trigger, Views, FTS5) NICHT mit TDBC importieren}
        {# -- TDBC-Statements duerfen nur EINEN Befehl enthalten}
        {# Workaround: SQLite-CLI direkt}
        {exec sqlite3 app.db < schema.sql}
        {# Danach normale TDBC-Verbindung oeffnen}
        {set db [tdbc::sqlite3::connection new app.db]}
    }}
    {title "AUTOINCREMENT + lastInsertRowid" type code content {
        {set sql "CREATE TABLE t (id INTEGER PRIMARY KEY AUTOINCREMENT, v TEXT)"}
        {$db allrows $sql}
        {set s [$db prepare "INSERT INTO t (v) VALUES (:v)"]}
        {set rs [$s execute [list v hallo]]; $rs close   ;# INSERT-Resultset schliessen!}
        {$s close}
        {# Letzte ID:}
        {set stmt [$db prepare "SELECT last_insert_rowid() AS id"]}
        {set rs [$stmt execute]}
        {$rs foreach row { puts [dict get $row id] }}
        {$rs close; $stmt close}
    }}
    {title "FTS5 Full-Text-Search" type code content {
        {# Virtuelle Tabelle anlegen}
        {$db allrows "CREATE VIRTUAL TABLE docs USING fts5(title, body)"}
        {# Einfuegen wie normal -- execute liefert IMMER ein Resultset, auch bei INSERT!}
        {set s [$db prepare "INSERT INTO docs (title, body) VALUES (:t, :b)"]}
        {set rs [$s execute [list t "Tcl Programming" b "Tcl ist eine Skriptsprache"]]; $rs close}
        {# Suchen}
        {set q [$db prepare "SELECT title FROM docs WHERE docs MATCH :pat"]}
        {set rs [$q execute [list pat "Tcl"]]}
        "$rs foreach r { puts [dict get $r title] }"
        {$rs close; $q close; $s close   ;# alle drei muessen geschlossen werden}
    }}
    {title "Pragmas" type code content {
        {# Performance + Sicherheit}
        {$db allrows "PRAGMA journal_mode = WAL"   ;# Concurrent reads}
        {$db allrows "PRAGMA foreign_keys = ON"    ;# Default OFF in SQLite!}
        {$db allrows "PRAGMA synchronous = NORMAL" ;# Trade-off Speed/Safety}
        {$db allrows "PRAGMA cache_size = -16000"  ;# 16 MB Cache}
        {# Pruefen}
        {set stmt [$db prepare "PRAGMA foreign_keys"]}
        {set rs [$stmt execute]}
        {$rs foreach r { puts $r }}
        {$rs close; $stmt close}
    }}
    {title "Transaktionen" type code content {
        "$db transaction {"
        {    set rs [$stmt execute [list n Alice]]; $rs close   ;# Resultset NIE leaken}
        {    set rs [$stmt execute [list n Bob]];   $rs close}
        {    if {$cond} { error "rollback" }}
        "}"
        {# Bei error: automatisch rollback und re-throw}
        {# Sonst: commit am Block-Ende}
    }}
    {title "Datentypen" type table mono 1 content {
        {{NULL}              {Tcl: leerer Wert / dict-Schluessel fehlt}}
        {{INTEGER}           {paramtype int / bigint / smallint}}
        {{REAL}              {paramtype double / float / real}}
        {{TEXT}              {paramtype varchar / text}}
        {{BLOB}              {paramtype blob  -- Binaer}}
        {{Datum/Zeit}        {paramtype timestamp  -- als ISO-String}}
        {{Affinity}          {SQLite ist typaffin -- Werte werden konvertiert}}
    }}
    {title "Stolperfallen" type hint content {
        {:memory: pro Connection privat -- 2 Connections sehen UNTERSCHIEDLICHE leere DBs.}
        {Foreign Keys default OFF -- IMMER PRAGMA foreign_keys = ON setzen.}
        {Schema mit Triggers / FTS5 / Views nicht via $db allrows -- direkt sqlite3-CLI nutzen.}
        {WAL-Mode persistiert -- Datei oeffnet danach IMMER mit WAL, ausser explizit zurueckschalten.}
        {SQLite mit gleichzeitigen Writern: Default-Lock blockiert -- mit -timeout absichern.}
        {execute liefert IMMER ein Resultset (auch bei INSERT/UPDATE) -- $rs close oder $db allrows verwenden, sonst Statement-Leak.}
    }}
}
