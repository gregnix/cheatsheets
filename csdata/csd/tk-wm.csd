title    "Tk wm -- Cheat Sheet"
subtitle "Fenster-Manager — Titel, Geometrie, transient, attributes"
sections {
    {title "Häufige Befehle" type table mono 1 content {
        {{title}             {wm title .w "Text"}}
        {{geometry}          {wm geometry .w widthxheight+x+y}}
        {{withdraw}          {wm withdraw .w — unsichtbar}}
        {{deiconify}         {wm deiconify .w — wieder sichtbar}}
        {{minsize}           {wm minsize .w w h}}
        {{maxsize}           {wm maxsize .w w h}}
        {{state}             {wm state .w  -- normal | iconic | withdrawn | zoomed; zoomed nur Win/macOS; X11: wm attributes . -zoomed}}
        {{iconphoto}         {wm iconphoto .w $imageObj  -- Fenster-Icon setzen (modern, statt iconbitmap)}}
    }}
    {title "Dialoge & Ebenen" type table mono 1 content {
        {{transient}         {wm transient .dialog .parent — an Parent gebunden}}
        {{attributes}        {wm attributes .w -topmost 1 — plattformabhängig}}
        {{overrideredirect}  {wm overrideredirect .w 1 — Rahmenlos}}
    }}
    {title "Weitere" type table mono 0 content {
        {{protocol}          {wm protocol .w WM_DELETE_WINDOW script}  1}
        {{resizable}         {wm resizable .w 0 0 — feste Größe}  1}
        {{focusmodel}        {wm focusmodel …}}
        {{grid}              {wm grid … — Raster-Hinweise}}
    }}
    {title "Beispiele" type code content {
        {wm title . "Meine App"}
        {wm geometry . 800x600+100+50}
        {wm protocol . WM_DELETE_WINDOW { exit 0 }}
    }}
    {title "Hinweise" type list content {
        {Viele wm-Optionen sind plattformspezifisch — manpage wm(n), Tk-Version testen.}
        {ttk::frame allein: wm gilt für Toplevel; . ist meist das Hauptfenster.}
    }}
}
