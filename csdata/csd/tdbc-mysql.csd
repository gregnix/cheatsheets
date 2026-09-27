title    "tdbc::mysql -- Cheat Sheet"
subtitle "TDBC-Treiber fuer MySQL und MariaDB -- AUTO_INCREMENT, Stored Procs"
sections {
    {title "Setup" type code content {
        {package require tdbc::mysql}
        {set db [tdbc::mysql::connection new -host localhost -port 3306 -database mydb -user gregor -password geheim]}
        {# Mit Socket statt TCP}
        {set db [tdbc::mysql::connection new -socket /var/run/mysqld/mysqld.sock -database mydb -user gregor]}
    }}
    {title "Verbindungs-Optionen" type table mono 1 content {
        {{-host}             {DB-Host (default localhost)}}
        {{-port}             {Port (default 3306)}}
        {{-socket}           {Unix-Socket-Pfad (statt host+port)}}
        {{-database / -db}   {Datenbank}}
        {{-user}             {Login}}
        {{-password / -passwd} {Passwort}}
        {{-ssl_key / -ssl_cert / -ssl_ca} {TLS (Underscores; auch -ssl_capath -ssl_cipher)}}
        {{-encoding}         {nur utf-8 -- Server-Charset per SET NAMES utf8mb4}}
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
    {title "AUTO_INCREMENT + LAST_INSERT_ID" type code content {
        {$db allrows "CREATE TABLE t (id INT AUTO_INCREMENT PRIMARY KEY, v TEXT)"}
        {set s [$db prepare "INSERT INTO t (v) VALUES (:v)"]}
        {set rs [$s execute [list v hallo]]; $rs close; $s close}
        {# Letzte ID aus DERSELBEN Connection abfragen}
        {set stmt [$db prepare "SELECT LAST_INSERT_ID() AS id"]}
        {set rs [$stmt execute]}
        {$rs foreach row { puts [dict get $row id] }}
        {$rs close; $stmt close}
        {# WICHTIG: pro Connection -- bei Pool gehts schief}
    }}
    {title "MySQL-Datentypen" type table mono 1 content {
        {{TINYINT / INT / BIGINT} {paramtype tinyint / int / bigint}}
        {{FLOAT / DOUBLE / DECIMAL} {paramtype float / double / decimal}}
        {{VARCHAR(N) / TEXT} {paramtype varchar / text}}
        {{BLOB / LONGBLOB}   {paramtype blob}}
        {{ENUM / SET}        {paramtype varchar -- Tcl als String}}
        {{DATETIME / TIMESTAMP} {paramtype timestamp -- ISO-String}}
        {{JSON (5.7+)}       {paramtype text -- JSON-Validierung serverseitig}}
        {{utf8mb4}           {EMPFOHLEN -- echtes UTF-8 inkl. 4-Byte-Codepoints}}
    }}
    {title "Stored Procedures" type code content {
        {# Procedure aufrufen}
        {set s [$db prepare "CALL myProc(:p1, :p2)"]}
        {set rs [$s execute [list p1 42 p2 "hallo"]]}
        "$rs foreach row {"
        {    puts $row}
        "}"
        {$rs close; $s close}
        {# OUT-Parameter werden via SELECT @var nach CALL geholt}
        {$db allrows "CALL myProc(@out)"}
        {set stmt [$db prepare "SELECT @out AS result"]}
        {set rs [$stmt execute]}
        {$rs foreach row { puts [dict get $row result] }}
        {$rs close; $stmt close}
    }}
    {title "Charset / Collation" type code content {
        {# Connect-Encoding ist utf-8; Server-Charset extra:}
        {set db [tdbc::mysql::connection new ... -encoding utf-8]}
        {# In SQL:}
        {$db allrows "SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci"}
        {# Beim Schema-Anlegen:}
        {$db allrows "CREATE TABLE t (...) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci"}
    }}
    {title "Replikation / Read-Only" type code content {
        {# Read-Replica}
        {set ro [tdbc::mysql::connection new -host replica.example.com -database app -user reader -password $pw]}
        {# Read-Only-Connection enforced via SET TRANSACTION:}
        {$ro allrows "SET TRANSACTION READ ONLY"}
        {set q [$ro prepare "SELECT COUNT(*) AS n FROM users"]}
        {set rs [$q execute]; $rs nextrow row; $rs close; $q close}
        {# NO_WRITE_TO_BINLOG ist Hint fuer DDL/DML -- nicht fuer SELECT (das schreibt sowieso nicht ins Binlog)}
    }}
    {title "Transaktionen + Engines" type table mono 0 content {
        {{InnoDB}            {Default ab 5.5 -- Transaktional, FK supported}}
        {{MyISAM}            {KEINE Transaktionen, KEINE FK -- begintransaction wirkungslos}}
        {{Memory / HEAP}     {RAM, fluechtig, keine Transaktionen}}
        {{Test}              {SHOW TABLE STATUS WHERE Name = 't' -- Engine ablesen}}
    }}
    {title "Stolperfallen" type hint content {
        {utf8 in MySQL ist NUR 3 Bytes -- 4-Byte-Emojis brauchen utf8mb4. Standard auf utf8mb4 setzen.}
        {LAST_INSERT_ID() ist PRO Connection -- bei Connection-Pool und Concurrent-Inserts vermurkst.}
        {AUTO_INCREMENT-Werte koennen LUECKEN haben (Rollback verbraucht ID). Nicht als Zaehler missbrauchen.}
        {Stored Procedures + TDBC: nur EIN Resultset wird zugaenglich -- multiple SELECTs brauchen Workaround.}
        {MySQL-Default-isolation = REPEATABLE READ (ungewoehnlich), READ COMMITTED via SET TRANSACTION setzen.}
    }}
}
