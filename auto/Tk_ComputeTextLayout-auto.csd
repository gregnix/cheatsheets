# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tk_ComputeTextLayout -- Cheat Sheet"
subtitle "routines to measure and display single-font, multi-line, justified text."
sections {
    {title "Synopsis" type code content {
        {Tk_TextLayout Tk_ComputeTextLayout(tkfont, string, numChars, wrapLength, justify, flags, widthPtr, heightPtr)}
        {Tk_FreeTextLayout(layout)}
        {Tk_DrawTextLayout(display, drawable, gc, layout, x, y, firstChar, lastChar)}
        {Tk_UnderlineTextLayout(display, drawable, gc, layout, x, y, underline)}
        {Tcl_Size Tk_PointToChar(layout, x, y)}
        {int Tk_CharBbox(layout, index, xPtr, yPtr, widthPtr, heightPtr)}
        {int Tk_DistanceToTextLayout(layout, x, y)}
        {int Tk_IntersectTextLayout(layout, x, y, width, height)}
        {Tk_TextLayoutToPostscript(interp, layout)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (43x in dieser Page)}
    }}
}
