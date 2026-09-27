title    "Tcl format & scan -- Cheat Sheet"
subtitle "format, scan, binary scan, binary format"
sections {
    {title "format -- Zahlen" type table mono 1 content {
        {{%d}                {format "%d" 42        -> 42}}
        {{%05d}              {format "%05d" 42      -> 00042}}
        {{%-10d}             {format "%-10d|" 42    -> "42        |"}}
        {{%+d}               {format "%+d" 42       -> +42}}
        {{%x}                {format "%x" 255       -> ff}}
        {{%X}                {format "%X" 255       -> FF}}
        {{%08x}              {format "%08x" 255     -> 000000ff}}
        {{%o}                {format "%o" 8         -> 10}}
        {{%b}                {format "%b" 10        -> 1010  -- Binary (schon Tcl 8.6)}}
    }}
    {title "format -- Gleitkomma" type table mono 1 content {
        {{%f}                {format "%f" 3.14159   -> 3.141590}}
        {{%.2f}              {format "%.2f" 3.14159 -> 3.14}}
        {{%10.2f}            {format "%10.2f" 3.14  -> "      3.14"}}
        {{%e}                {format "%e" 12345.0   -> 1.234500e+04}}
        {{%.3e}              {format "%.3e" 12345.0 -> 1.234e+04}}
        {{%g}                {format "%g" 0.00123   -> 0.00123}}
        {{%g large}          {format "%g" 1234567.0 -> 1.23457e+06}}
    }}
    {title "format -- Strings" type table mono 1 content {
        {{%s}                {format "%s" "hello"   -> hello}}
        {{%10s}              {format "%10s" "hi"    -> "        hi"}}
        {{%-10s}             {format "%-10s|" "hi"  -> "hi        |"}}
        {{%.3s}              {format "%.3s" "hello" -> hel}}
        {{%c}                {format "%c" 65        -> A}}
    }}
    {title "format -- Mehrere Argumente" type table mono 1 content {
        {{multi}             {format "%s: %d" "count" 42 -> "count: 42"}}
        {{padding}           {format "%-8s %5.2f" "pi" 3.14159}}
        {{repeat %1$}        {format "%1\$s %1\$s" "echo" -> "echo echo"}}
        {{%% literal}        {format "100%% done"  -> "100% done"}}
    }}
    {title "scan -- Zahlen" type table mono 1 content {
        {{%d}                {scan "42" "%d" x    ;# x=42}}
        {{%f}                {scan "3.14" "%f" x  ;# x=3.14}}
        {{%x}                {scan "ff" "%x" x    ;# x=255}}
        {{%o}                {scan "10" "%o" x    ;# x=8}}
        {{return}            {scan returns # of matched items}  0}
        {{no var}            {set n [scan "42" "%d"]  ;# n=42}}
    }}
    {title "scan -- Mehrere Felder" type table mono 1 content {
        {{multi}             {scan "1 2 3" "%d %d %d" a b c}}
        {{string}            {scan "hello 42" "%s %d" s n}}
        {{date}              {scan "2026-03-31" "%d-%d-%d" y m d}}
        {{partial}           {scan "a b c" "%s %s" x  ;# returns 1}}
        {{skip %*}           {scan "1 2 3" "%d %*d %d" a b  ;# skip middle}}
        {{width}             {scan "hello" "%3s" x  ;# x=hel}}
    }}
    {title "scan -- Zeichenklassen" type table mono 1 content {
        {{%[az]}             {scan "hello!" "%\[a-z\]" x  ;# x=hello}}
        {{%[^\ ]}            {scan "hello world" "%\[^ \]" x  ;# x=hello}}
        {{%c}                {scan "A" "%c" x  ;# x=65}}
        {{match all}         {scan "abc123" "%\[a-z\]%\[0-9\]" s n}}
    }}
    {title "binary format" type table mono 1 content {
        {{c}                 {binary format c 65    ;# 1 byte}}
        {{s}                 {binary format s 256   ;# 2 bytes LE}}
        {{S}                 {binary format S 256   ;# 2 bytes BE}}
        {{i}                 {binary format i 1000  ;# 4 bytes LE}}
        {{I}                 {binary format I 1000  ;# 4 bytes BE}}
        {{w}                 {binary format w $n    ;# 8 bytes LE}}
        {{f}                 {binary format f 3.14  ;# float 4 bytes}}
        {{d}                 {binary format d 3.14  ;# double 8 bytes}}
        {{a}                 {binary format a5 "hello"  ;# 5 bytes}}
        {{H}                 {binary format H* "ff00"   ;# hex->bytes}}
    }}
    {title "binary scan" type table mono 1 content {
        {{c}                 {binary scan $b c x   ;# 1 signed byte}}
        {{cu}                {binary scan $b cu x  ;# 1 unsigned byte}}
        {{su}                {binary scan $b su x  ;# 2 bytes LITTLE-Endian unsigned (lowercase=LE!)}}
        {{iu}                {binary scan $b iu x  ;# 4 bytes LITTLE-Endian unsigned (lowercase=LE!)}}
        {{W}                 {binary scan $b W x   ;# 8 bytes BE signed}}
        {{Wu}                {binary scan $b Wu x  ;# u-Flag schon 8.6; 8 bytes BE}}
        {{Workaround 8.6}    {nach W: set u [expr {$x & 0xFFFFFFFFFFFFFFFF}]  -- 8.6 hat kein unsigned > 2^63-1}}
        {{f}                 {binary scan $b f x   ;# float}}
        {{H*}                {binary scan $b H* hex  ;# all as hex}}
        {{@}                 {binary scan $b @4iu x  ;# skip 4 bytes}}
        {{multi}             {binary scan $b IuIu a b  ;# two uint32}}
    }}
    {title "Tipps & Fallen" type table mono 0 content {
        {{Genauigkeit}       {%.15g fuer max. Genauigkeit}}
        {{Tausender}         {kein %,d in Tcl -- manuell formatieren}}
        {{scan Liste}        {split + scan kombo: foreach x $list ...}}
        {{W signed}          {binary scan W gibt signed; u geht in 8.6, Werte > 2^63-1 nicht als unsigned}}
        {{encoding}          {binary scan/format: immer bytes, kein encoding}}
        {{Tcl9}              {kein binary scan W Problem in Tcl 9 (64-bit native)}}
    }}
}
