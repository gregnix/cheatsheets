title    "mdstack 0.1 -- Cheat Sheet"
subtitle "Orchestrator 0.1; Module mdstack::parser/viewer/html/pdf/theme"
sections {
    {title "setup" type code content {
        {tcl::tm::path add /path/to/mdstack/lib}
        {package require mdstack 0.1}
        {# Schwesterpakete -- nicht mdparser/mdviewer:}
        {package require mdstack::parser 0.8}
        {package require mdstack::viewer 0.4}
        {package require mdstack::html 0.2}
        {package require mdstack::pdf 0.3}
        {package require mdstack::theme 0.1}
    }}
    {title "mdstack Orchestrator" type table mono 1 content {
        {{push}              {mdstack::push $id $text $source}  1}
        {{pop / goto}        {mdstack::pop; mdstack::goto $index}  1}
        {{current}           {mdstack::current  ;# Dict id/text/source}  1}
        {{history}           {mdstack::history}}
        {{setEditorAPI}      {mdstack::setEditorAPI get set clear isModified}}
        {{setPreviewAPI}     {mdstack::setPreviewAPI updateCmd}}
        {{save}              {mdstack::save}}
    }}
    {title "mdstack::parser 0.8" type table mono 0 content {
        {{parse}             {set ast [mdstack::parser::parse $mdtext]}  1}
        {{validate}          {mdstack::parser::validate $ast}  1}
        {{supports}          {mdstack::parser::supports $feature}  1}
        {{anchorize}         {mdstack::parser::anchorize $title}  1}
        {{AST}               {Blockliste + Inlines, YAML-Frontmatter in Meta}}
    }}
    {title "mdstack::viewer 0.4" type table mono 1 content {
        {{create}            {mdstack::viewer::create $path}  1}
        {{render}            {mdstack::viewer::render $path $ast}  1}
        {{renderModel}       {mdstack::viewer::renderModel $path $doc}}
        {{widget}            {mdstack::viewer::widget $path}}
        {{gotoAnchor}        {mdstack::viewer::gotoAnchor $path $id}}
        {{setFontSize}       {mdstack::viewer::setFontSize $path $pt}}
    }}
    {title "mdstack::pdf 0.3" type table mono 1 content {
        {{export}            {mdstack::pdf::export $ast $out.pdf}  1}
        {{exportFile}        {mdstack::pdf::exportFile $in.md $out.pdf}  1}
        {{exportModel}       {mdstack::pdf::exportModel $doc $out.pdf}}
        {{configure}         {mdstack::pdf::configure -title T -pagesize A4}}
        {{Backend}           {docir::pdf / docir::mdSource}  0}
    }}
    {title "mdstack::html 0.2" type table mono 1 content {
        {{render}            {mdstack::html::render $ast ?-title T?}  1}
        {{export}            {mdstack::html::export $ast $out.html}  1}
        {{exportFile}        {mdstack::html::exportFile $in.md $out.html}}
        {{Optionen}          {-title -css -toc -lang -theme -encoding}}
    }}
    {title "mdstack::theme 0.1" type table mono 0 content {
        {{names}             {mdstack::theme::names}  1}
        {{current}           {mdstack::theme::current}  1}
        {{activate}          {mdstack::theme::activate hell}  1}
        {{color}             {mdstack::theme::color fg}}
        {{applyToViewer}     {mdstack::theme::applyToViewer $path}}
        {{Default}           {hell (nicht default/dark/print)}}
    }}
    {title "Weitere Module" type table mono 0 content {
        {{outline 0.1}       {mdstack::outline::create $path -- Widget, nicht extract}}
        {{stacknoteskit 0.1} {loadNote / loadCurrent / saveCurrent / syncFromEditor}}
        {{editorkit 0.2}     {Editor-Anbindung}}
        {{search 0.1}        {Suche im Modell}}
        {{Kein mdparser}     {alte Namen mdparser/mdviewer/mdpdf gibt es hier nicht}}
    }}
}
