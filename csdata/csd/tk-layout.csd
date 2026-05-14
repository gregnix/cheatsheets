title    "Tk Layout & Widgets -- Cheat Sheet"
subtitle "grid, pack, place, ttk, bind, event"
sections {
    {title "grid" type table mono 1 content {
        {{grid}              {grid $w -row 0 -column 1 -sticky nsew}}
        {{columnspan}        {grid $w -columnspan 2}}
        {{rowspan}           {grid $w -rowspan 3}}
        {{padding}           {grid $w -padx 4 -pady 4 -ipadx 2}}
        {{weight}            {grid columnconfigure . 0 -weight 1}}
        {{minsize}           {grid rowconfigure . 1 -minsize 20}}
        {{remove}            {grid remove $w  ;# hide, keeps config}}
        {{forget}            {grid forget $w  ;# remove + lose config}}
        {{info}              {grid info $w}}
    }}
    {title "pack" type table mono 0 content {
        {{pack}              {pack $w -side left -fill x -expand 1}  1}
        {{side}              {-side top|bottom|left|right}}
        {{fill}              {-fill none|x|y|both}}
        {{expand}            {-expand 1  ;# claim extra space}}
        {{anchor}            {-anchor n|s|e|w|ne|...|center}}
        {{padding}           {-padx 4 -pady 4 -ipadx 2 -ipady 2}}
        {{after}             {pack $w -after $other}  1}
        {{before}            {pack $w -before $other}  1}
    }}
    {title "place" type table mono 1 content {
        {{absolute}          {place $w -x 50 -y 100}}
        {{relative}          {place $w -relx 0.5 -rely 0.5}}
        {{anchor}            {place $w -relx 0.5 -anchor center}}
        {{size}              {place $w -width 200 -height 100}}
        {{relsize}           {place $w -relwidth 1.0 -relheight 0.5}}
    }}
    {title "ttk widgets" type table mono 1 content {
        {{frame}             {ttk::frame .f -padding 8}}
        {{label}             {ttk::label .l -text "Hi" -font {H 12}}}
        {{button}            {ttk::button .b -text "OK" -command cmd}}
        {{entry}             {ttk::entry .e -textvariable myvar}}
        {{combobox}          {ttk::combobox .c -values {a b c}}}
        {{checkbutton}       {ttk::checkbutton .cb -variable v}}
        {{radiobutton}       {ttk::radiobutton .rb -value x -var v}}
        {{spinbox}           {ttk::spinbox .s -from 0 -to 100}}
        {{notebook}          {ttk::notebook .nb}}
        {{treeview}          {ttk::treeview .t -columns {A B}}}
        {{scrollbar}         {ttk::scrollbar .sb -command {.t yview}}}
        {{separator}         {ttk::separator .sep -orient horizontal}}
        {{progressbar}       {ttk::progressbar .p -variable pct}}
    }}
    {title "bind / event" type table mono 1 content {
        {{bind B-1}          {bind $w <Button-1> {handler %x %y}}}
        {{bind key}          {bind $w <Return> {submit}}}
        {{bind all}          {bind all <Escape> {exit}}}
        {{unbind}            {bind $w <Button-1> {}}}
        {{event subs}        {%x %y %k %K %b %w %h %W %X %Y %s %A}  0}
        {{virtual}           {event generate $w <<MyEvent>>}}
        {{after}             {after 500 {callback}}}
        {{after cancel}      {after cancel $id}}
        {{update}            {update idletasks}}
    }}
    {title "wm / winfo" type table mono 1 content {
        {{title}             {wm title . "My App"}}
        {{geometry}          {wm geometry . 800x600+100+50}}
        {{resizable}         {wm resizable . 1 0  ;# x y}}
        {{withdraw}          {wm withdraw .}}
        {{deiconify}         {wm deiconify .}}
        {{protocol}          {wm protocol . WM_DELETE_WINDOW {exit}}}
        {{winfo width}       {winfo width $w}}
        {{winfo class}       {winfo class $w}}
        {{winfo exists}      {winfo exists $w}}
        {{winfo children}    {winfo children .}}
    }}
    {title "font" type table mono 1 content {
        {{configure}         {font configure TkDefaultFont -size 11}}
        {{create}            {font create myFont -family Helvetica -size 12}}
        {{measure}           {font measure myFont "text"}}
        {{metrics}           {font metrics myFont -ascent}}
        {{families}          {font families}}
    }}
    {title "Eigene Cheat-Sheets" type list content {
        {pack.csd, grid.csd, place.csd — Geometrie-Manager vertieft.}
        {apply-lambda.csd, tailcall.csd — source-eval-apply / coroutine-Doku in 00zusatz.}
    }}
}
