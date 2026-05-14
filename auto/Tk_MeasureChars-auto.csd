# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tk_MeasureChars -- Cheat Sheet"
subtitle "routines to measure and display simple single-line strings."
sections {
    {title "Synopsis" type code content {
        {int Tk_MeasureChars(tkfont, string, numBytes, maxPixels, flags, lengthPtr)}
        {int Tk_MeasureCharsInContext(tkfont, string, numBytes, rangeStart, rangeLength, maxPixels, flags, lengthPtr)}
        {int Tk_TextWidth(tkfont, string, numBytes)}
        {Tk_DrawChars(display, drawable, gc, tkfont, string, numBytes, x, y)}
        {Tk_DrawCharsInContext(display, drawable, gc, tkfont, string, numBytes, rangeStart, rangeLength, x, y)}
        {Tk_UnderlineChars(display, drawable, gc, tkfont, string, x, y, firstByte, lastByte)}
        {Tk_UnderlineCharsInContext(display, drawable, gc, tkfont, string, numBytes, x, y, firstByte, lastByte)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (54x in dieser Page)}
    }}
    {title "See also" type list content {
        {font(n)}
        {FontId(3)}
    }}
}
