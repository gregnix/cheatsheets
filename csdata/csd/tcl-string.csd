title    "Tcl String Commands -- Cheat Sheet"
subtitle "string, regexp, regsub, format, scan, encoding"
sections {
    {title "string basics" type table mono 1 content {
        {{length}            {string length $s}}
        {{index}             {string index $s 0}}
        {{range}             {string range $s 2 end}}
        {{first}             {string first "sub" $s ?start?}}
        {{last}              {string last "sub" $s}}
        {{reverse}           {string reverse $s}}
        {{repeat}            {string repeat "ab" 3  -> ababab}}
        {{append}            {append var "text"}}
    }}
    {title "string transform" type table mono 1 content {
        {{toupper}           {string toupper $s}}
        {{tolower}           {string tolower $s}}
        {{totitle}           {string totitle $s}}
        {{trim}              {string trim $s ?chars?}}
        {{trimleft}          {string trimleft $s}}
        {{trimright}         {string trimright $s}}
        {{map}               {string map {a A e E} $s}}
        {{replace}           {string replace $s 2 4 "new"}}
    }}
    {title "string test" type table mono 1 content {
        {{equal}             {string equal ?-nocase? $a $b}}
        {{compare}           {string compare ?-nocase? $a $b}}
        {{match}             {string match -nocase "foo*" $s}}
        {{is}                {string is integer/double/alpha/... $s}}
        {{is alnum}          {string is alnum $s  ;# letters+digits}}
        {{is space}          {string is space $s}}
    }}
    {title "format / scan" type table mono 1 content {
        {{format}            {format "%.2f" 3.14159}}
        {{format}            {format "%05d" 42  -> 00042}}
        {{format}            {format "%-10s|" "hi"  -> "hi        |"}}
        {{scan}              {scan "3.14" "%f" x  ;# x=3.14}}
        {{scan multi}        {scan "1 2 3" "%d %d %d" a b c}}
    }}
    {title "regexp" type table mono 1 content {
        {{match}             {regexp {^\d+$} $s}}
        {{capture}           {regexp {(\w+)@(\w+)} $s -> u d}}
        {{-nocase}           {regexp -nocase {foo} $s}}
        {{-all}              {regexp -all {\d+} $s}}
        {{-inline}           {regexp -inline -all {\d+} $s}}
        {{anchors}           {^ $ start/end  \\y Wortgrenze (\\b ist Backspace)}  0}
        {{classes}           {\d \w \s \D \W \S}}
    }}
    {title "regsub" type table mono 1 content {
        {{basic}             {regsub {\s+} $s " " result}}
        {{-all}              {regsub -all {\s+} $s "_" result}}
        {{-nocase}           {regsub -nocase {foo} $s "bar" r}}
        {{backrefs}          {regsub {(\w+)} $s {[\1]} r}}
        {{return}            {set s [regsub -all {x} $s "y"]}}
    }}
    {title "encoding" type table mono 1 content {
        {{list}              {encoding names}}
        {{system}            {encoding system  ;# current default}}
        {{convertfrom}       {encoding convertfrom utf-8 $bytes}}
        {{convertto}         {encoding convertto utf-8 $str}}
        {{Tcl 9}             {strings are always Unicode in Tcl 9}  0}
        {{binary}            {binary scan $bytes H* hex}}
    }}
    {title "string tricks" type table mono 1 content {
        {{split}             {split "a,b,c" ,  -> {a b c}}}
        {{join}              {join {a b c} ,   -> a,b,c}}
        {{subst}             {subst "1+1=[expr {1+1}]"}}
        {{lsearch str}       {lsearch -exact $list $str}}
        {{contains}          {string first $sub $s  >= 0}}
        {{empty}             {expr {$s eq {}}}}
    }}
}
