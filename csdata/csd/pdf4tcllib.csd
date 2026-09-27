title    "pdf4tcllib 0.6.5 -- Cheat Sheet"
subtitle "fonts, page::context, text, table, drawing, form"
sections {
    {title "setup" type code content {
        {tcl::tm::path add /path/to/lib}
        {package require pdf4tcllib 0.6}
        {pdf4tcllib::fonts::init -cid 1}
        {set ctx [pdf4tcllib::page::context a4 -margin 20 -orient true]}
        {set pdf [::pdf4tcl::new %AUTO% -paper a4 -orient true]}
        {$pdf startPage}
    }}
    {title "page::context keys" type table mono 0 content {
        {{left}              {dict get $ctx left   ;# left margin}}
        {{top}               {dict get $ctx top    ;# top margin}}
        {{bottom}            {dict get $ctx bottom ;# bottom margin}}
        {{text_w}            {dict get $ctx text_w ;# usable width}}
        {{text_h}            {dict get $ctx text_h ;# usable height}}
        {{page_w}            {dict get $ctx page_w}}
        {{page_h}            {dict get $ctx page_h}}
        {{SY}                {dict get $ctx SY  ;# orient y-factor}}
    }}
    {title "fonts" type table mono 1 content {
        {{init}              {pdf4tcllib::fonts::init ?-cid 1?  ;# Default -cid 0}}
        {{setFont}           {pdf4tcllib::fonts::setFont $pdf 12}}
        {{setFont style}     {fonts::setFont $pdf 12 Helvetica Bold}}
        {{fontSans}          {pdf4tcllib::fonts::fontSans}}
        {{fontSansBold}      {pdf4tcllib::fonts::fontSansBold}}
        {{fontMono}          {pdf4tcllib::fonts::fontMono}}
        {{hasTtf}            {pdf4tcllib::fonts::hasTtf}}
        {{widthFactor}       {pdf4tcllib::fonts::widthFactor $fname}}
    }}
    {title "page helpers" type table mono 1 content {
        {{header}            {pdf4tcllib::page::header $pdf $ctx "Title"}}
        {{footer}            {pdf4tcllib::page::footer $pdf $ctx "p" $n}}
        {{number}            {pdf4tcllib::page::number $pdf $ctx $n}}
        {{centerText}        {pdf4tcllib::page::centerText $pdf $ctx $t $y}}
        {{debugGrid}         {pdf4tcllib::page::debugGrid $pdf $ctx}}
        {{lineheight}        {pdf4tcllib::page::lineheight $fs}}
        {{_advance}          {pdf4tcllib::page::_advance $ctx yVar $step}}
    }}
    {title "text" type table mono 1 content {
        {{width}             {pdf4tcllib::text::width $t $fs $fn}}
        {{wrap}              {pdf4tcllib::text::wrap $line $maxW $fs $fn}}
        {{truncate}          {pdf4tcllib::text::truncate $t $w $fs $fn}}
        {{expandTabs}        {pdf4tcllib::text::expandTabs $line 4}}
        {{detectFont}        {pdf4tcllib::text::detectFont $line}}
        {{writeParagraph}    {text::writeParagraph $pdf $text $x $y $width}}
    }}
    {title "unicode" type table mono 1 content {
        {{sanitize}          {pdf4tcllib::unicode::sanitize $line}}
        {{safeText}          {pdf4tcllib::unicode::safeText $pdf $t -x -y}}
        {{readFile}          {pdf4tcllib::unicode::readFile $path}}
        {{preprocessBytes}   {unicode::preprocessBytes $data}}
    }}
    {title "table" type table mono 0 content {
        {{simpleTable}       {table::simpleTable $pdf $x $y $col_widths $rows ?-zebra 1?}  1}
        {{render}            {table::render $pdf $tableData $x y $maxW $yTop $yBot pageNo $pageW $pageH $m $fs $lineH}  1}
        {{header}            {tableData: {headers aligns row1 row2 ...} siehe d04_tables.tcl}}
        {{aligns}            {{left right center}  ;# pro Spalte}}
        {{rows}              {{z1 z2} {z3 z4}  ;# Zellen pro Zeile}}
    }}
    {title "drawing" type table mono 1 content {
        {{roundedRect}       {drawing::roundedRect $pdf $x $y $w $h $r}}
        {{polygon}           {drawing::polygon $pdf $cx $cy $r $sides}}
        {{star}              {drawing::star $pdf $cx $cy $r ?points?}}
        {{gradient v}        {drawing::gradient_v $pdf $x $y $w $h $c1 $c2}}
        {{gradient h}        {drawing::gradient_h $pdf $x $y $w $h $c1 $c2}}
        {{textRotated}       {drawing::textRotated $pdf $t $x $y $angle $fs}}
        {{frame}             {drawing::frame $pdf $x $y $w $h}}
        {{separator}         {drawing::separator $pdf $x $y $w}}
    }}
    {title "form layout" type table mono 1 content {
        {{configure}         {pdf4tcllib::form::configure -labelW 90 -fieldH 16}}
        {{section}           {form::section $pdf $ctx yVar "Titel"}}
        {{labelField}        {form::labelField $pdf $ctx yVar "Name" text}}
        {{row}               {form::row $pdf $ctx yVar {{Name text} {Qty int}}}}
        {{separator}         {form::separator $pdf $ctx yVar}}
        {{orderTable}        {form::orderTable $pdf $ctx yVar $hdrs $cols $rows}}
        {{sumLine}           {form::sumLine $pdf $ctx yVar $cols "Total" $val}}
    }}
}
