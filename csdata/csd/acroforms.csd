title    "AcroForm (pdf4tcl 0.9.4.x) -- Cheat Sheet"
subtitle "addForm, Ff-Flags, AP-Streams, FDF/XFDF Export"
sections {
    {title "addForm types" type table mono 1 content {
        {{text}              {addForm text x y w h -id id -init "v"}}
        {{password}          {addForm password x y w h -id id}}
        {{checkbutton}       {addForm checkbutton x y w h -id id}}
        {{combobox}          {addForm combobox x y w h -options {a b c}}}
        {{listbox}           {addForm listbox x y w h -options {a b c}}}
        {{radiobutton}       {addForm radiobutton x y w h -group g -value v}}
        {{pushbutton}        {addForm pushbutton x y w h -caption "OK"}}
        {{signature}         {addForm signature x y w h -id sig ?-label "Signature"?}}
    }}
    {title "addForm options" type table mono 0 content {
        {{-id}               {field name (unique ID)}}
        {{-init}             {default value (radiobutton: -value statt -init)}}
        {{-caption}          {visible label (pushbutton)}}
        {{-label}            {placeholder text (signature only)}}
        {{-options}          {list of choices (combo/listbox)}}
        {{-group}            {radio group name}}
        {{-value}            {radio value (within group)}}
        {{-required}         {1 = field required}}
        {{-readonly}         {1 = read only}}
        {{-multiline}        {1 = multiline text field}}
        {{-editable}         {1 = combobox accepts free input}}
        {{-multiselect}      {1 = listbox multi-select}}
    }}
    {title "Ff flag constants" type table mono 0 content {
        {{READONLY}          {1}}
        {{REQUIRED}          {2}}
        {{NOEXPORT}          {4}}
        {{MULTILINE}         {4096}}
        {{PASSWORD}          {8192}}
        {{NOTOGGLEOFF}       {16384  ;# radio: one always selected}}
        {{RADIO}             {32768}}
        {{PUSHBUTTON}        {65536}}
        {{COMBO}             {131072}}
        {{EDIT}              {262144  ;# editable combo}}
    }}
    {title "AP stream helpers" type table mono 0 content {
        {{_BuildTextAP}      {internal: text field appearance}}
        {{_BuildCheckAP}     {internal: checkbutton on/off}}
        {{_BuildComboAP}     {internal: combobox appearance}}
        {{_BuildListAP}      {internal: listbox appearance}}
        {{_BuildRadioAP}     {internal: radiobutton appearance}}
        {{_BuildButtonAP}    {internal: pushbutton appearance}}
        {{NeedAppearances}   {NEVER set -- breaks digital signatures}}
        {{QuoteString}       {QuoteString $str  ;# PDF string escape}  1}
    }}
    {title "encryption + forms" type table mono 0 content {
        {{strings}           {/T /DA /V strings are encrypted}}
        {{bug}               {AcroForm string encryption bug: workaround}}
        {{workaround}        {use forms without encryption}}
        {{AES-128}           {V=4/R=4: strings encrypted in 0.9.4.11+}}
        {{AES-256}           {V=5/R=6: strings encrypted in 0.9.4.16+}}
    }}
    {title "FDF / XFDF export" type table mono 1 content {
        {{exportForms FDF}   {pdf4tcl::exportForms infile.pdf out.fdf -format fdf  ;# Default-Format ist fdf}}
        {{exportForms XFDF}  {pdf4tcl::exportForms infile.pdf out.xfdf -format xfdf}}
        {{Optionen}          {?-format fdf|xfdf? ?-password pw?  -- Rueckgabe: Anzahl Felder}}
        {{getForms}          {pdf4tcl::getForms infile.pdf}}
        {{FDF format}        {ISO 32000 SS12.7.7}  0}
        {{XFDF format}       {ISO 32000 SS12.7.8, human-readable XML}  0}
    }}
    {title "radio group pattern" type code content {
        {# Radio buttons share -group name}
        {$pdf addForm radiobutton $x $y 12 12 -group size -value small}
        {$pdf addForm radiobutton $x $y2 12 12 -group size -value large}
        {# Group finalized at write time}
    }}
    {title "rules" type table mono 0 content {
        {{unique name}       {each field needs a unique -id}}
        {{no NeedApp}        {NeedAppearances must never be set}}
        {{orient}            {coordinates in document units (-orient true)}}
        {{fonts}             {DA uses /Helvetica or embedded font}}
        {{PDF/A}             {forms allowed in PDF/A-1b+}}
        {{signature}         {placeholder only -- no cert signing}}
    }}
}
