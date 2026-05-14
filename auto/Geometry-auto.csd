# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Geometry -- Cheat Sheet"
subtitle "Tk themed geometry utilities"
sections {
    {title "Synopsis" type code content {
        {Ttk_Box Ttk_MakeBox(int x, int y, int width, int height);}
        {Ttk_Box Ttk_PadBox(Ttk_Box parcel, Ttk_Padding padding);}
        {Ttk_Box Ttk_ExpandBox(Ttk_Box parcel, Ttk_Padding padding);}
        {Ttk_Box Ttk_PackBox(Ttk_Box *cavity, int width, int height, Ttk_Side side);}
        {Ttk_Box Ttk_StickBox(Ttk_Box parcel, int width, int height, unsigned sticky);}
        {Ttk_Box Ttk_PlaceBox(Ttk_Box *cavity, int width, int height, Ttk_Side side, unsigned sticky);}
        {Ttk_Box Ttk_AnchorBox(Ttk_Box parcel, int width, int height, Tk_Anchor anchor);}
        {Ttk_Padding Ttk_MakePadding(short left, short top, short right, short bottom);}
        {Ttk_Padding Ttk_UniformPadding(short border);}
        {Ttk_Padding Ttk_RelievePadding(Ttk_Padding padding, int relief);}
        {int Ttk_BoxContains(Ttk_Box box, int x, int y);}
        {int Ttk_GetPaddingFromObj(Tcl_Interp *interp, Tk_Window tkwin, Tcl_Obj *objPtr, Ttk_Padding *padding_rtn);}
        {int Ttk_GetBorderFromObj(Tcl_Interp *interp, Tcl_Obj *objPtr, Ttk_Padding *padding_rtn);}
        {int Ttk_GetStickyFromObj(Tcl_Interp *interp, Tcl_Obj *objPtr, int *sticky_rtn);}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (45x in dieser Page)}
    }}
    {title "See also" type list content {
        {Tk_GetReliefFromObj(3)}
        {Tk_GetPixelsFromObj(3)}
        {Tk_GetAnchorFromObj(3)}
    }}
}
