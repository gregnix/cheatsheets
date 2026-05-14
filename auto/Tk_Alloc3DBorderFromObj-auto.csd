# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tk_Alloc3DBorderFromObj -- Cheat Sheet"
subtitle "draw borders with three-dimensional appearance"
sections {
    {title "Synopsis" type code content {
        {Tk_3DBorder Tk_Alloc3DBorderFromObj(interp, tkwin, objPtr)}
        {Tk_ClipDrawableToRect(display, drawable, x, y, width, height)}
        {Tk_DrawHighlightBorder(tkwin, fgGC, bgGC, highlightWidth, drawable)}
        {Tk_3DBorder Tk_Get3DBorder(interp, tkwin, colorName)}
        {Tk_Get3DBorderColors(border, bgColorPtr, darkColorPtr, lightColorPtr)}
        {Tk_3DBorder Tk_Get3DBorderFromObj(tkwin, objPtr)}
        {Tk_Draw3DRectangle(tkwin, drawable, border, x, y, width, height, borderWidth, relief)}
        {Tk_Fill3DRectangle(tkwin, drawable, border, x, y, width, height, borderWidth, relief)}
        {Tk_Draw3DPolygon(tkwin, drawable, border, pointPtr, numPoints, polyBorderWidth, leftRelief)}
        {Tk_Fill3DPolygon(tkwin, drawable, border, pointPtr, numPoints, polyBorderWidth, leftRelief)}
        {Tk_3DVerticalBevel(tkwin, drawable, border, x, y, width, height, leftBevel, relief)}
        {Tk_3DHorizontalBevel(tkwin, drawable, border, x, y, width, height, leftIn, rightIn, topBevel, relief)}
        {Tk_SetBackgroundFromBorder(tkwin, border)}
        {const char * Tk_NameOf3DBorder(border)}
        {XColor * Tk_3DBorderColor(border)}
        {GC * Tk_3DBorderGC(tkwin, border, which)}
        {Tk_Free3DBorderFromObj(tkwin, objPtr)}
        {Tk_Free3DBorder(border)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (85x in dieser Page)}
    }}
}
