title    "mdstack 0.3.3 -- Cheat Sheet"
subtitle "mdparser, mdviewer, mdpdf, mdhtml, mdtheme, mdoutline"
sections {
    {title "setup" type code content {
        {tcl::tm::path add /path/to/vendors/tm}
        {package require mdstack 0.3.3}
        ""
        {# Einzelne Module:}
        {package require mdparser}
        {package require mdviewer}
        {package require mdpdf}
    }}
    {title "mdparser" type table mono 0 content {
        {{parse}             {mdparser::parse $mdtext}  1}
        {{parseFile}         {mdparser::parseFile $path}  1}
        {{tokens}            {returns token list: {type content meta}}}
        {{types}             {h1 h2 h3 para code ul ol blockquote hr}}
        {{inline}            {bold italic code link image}}
    }}
    {title "mdviewer" type table mono 1 content {
        {{new}               {mdviewer::new .viewer -width 600}}
        {{render}            {.viewer render $mdtext}}
        {{renderFile}        {.viewer renderFile $path}}
        {{configure}         {.viewer configure -theme dark}}
        {{scroll}            {.viewer yview moveto 0.5}}
        {{theme}             {mdviewer::setTheme default|dark|print}}
    }}
    {title "mdpdf" type table mono 1 content {
        {{render}            {mdpdf::render $pdf $mdtext $ctx}}
        {{renderFile}        {mdpdf::renderFile $pdf $path $ctx}}
        {{setTheme}          {mdpdf::setTheme $themeDict}}
        {{ctx}               {page::context a4 -margin 20 -orient true}}
        {{fonts}             {fonts::init first  ;# TTF for Unicode}  0}
        {{multipage}         {respects ctx top/bottom for page breaks}  0}
    }}
    {title "mdhtml" type table mono 1 content {
        {{render}            {mdhtml::render $mdtext}}
        {{renderFile}        {mdhtml::renderFile $path}}
        {{template}          {mdhtml::render $md -template $html}}
        {{standalone}        {mdhtml::render $md -standalone 1}}
    }}
    {title "mdtheme" type table mono 0 content {
        {{get}               {mdtheme::get default}  1}
        {{set}               {mdtheme::set myTheme $dict}  1}
        {{keys}              {h1 h2 h3 h4 para code ul ol blockquote hr}}
        {{font keys}         {font size color bold italic}}
        {{spacing}           {spaceBefore spaceAfter lineSpacing}}
        {{colors}            {foreground background codeBackground}}
    }}
    {title "mdoutline" type table mono 1 content {
        {{extract}           {mdoutline::extract $mdtext}}
        {{returns}           {list of {level title anchor}}  0}
        {{toTOC}             {mdoutline::toTOC $outline}}
        {{bookmarks}         {mdoutline::addBookmarks $pdf $outline}}
    }}
    {title "mdstacknoteskit" type table mono 0 content {
        {{render}            {mdstacknoteskit::render $pdf $notes $ctx}  1}
        {{layout}            {two-column notes layout}}
        {{pagebreak}         {--- (HR) inserts page break in notes}}
    }}
    {title "mdhelp4 integration" type table mono 0 content {
        {{consumer}          {mdhelp4 is primary mdstack consumer}}
        {{tests}             {179 tests, fully English (code+UI)}}
        {{version}           {package require mdstack 0.3.3}  1}
        {{vendors}           {vendors/tm/mdstack-0.3.3.tm}}
    }}
}
