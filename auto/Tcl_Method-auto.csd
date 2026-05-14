# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_Method -- Cheat Sheet"
subtitle "manipulate methods and method-call contexts"
sections {
    {title "Synopsis" type code content {
        {Tcl_Method Tcl_NewMethod(interp, class, nameObj, flags, methodTypePtr, clientData)}
        {Tcl_Method Tcl_NewMethod2(interp, class, nameObj, flags, methodType2Ptr, clientData)}
        {Tcl_Method Tcl_NewInstanceMethod(interp, object, nameObj, flags, methodTypePtr, clientData)}
        {Tcl_Method Tcl_NewInstanceMethod2(interp, object, nameObj, flags, methodType2Ptr, clientData)}
        {Tcl_ClassSetConstructor(interp, class, method)}
        {Tcl_ClassSetDestructor(interp, class, method)}
        {Tcl_Class Tcl_MethodDeclarerClass(method)}
        {Tcl_Object Tcl_MethodDeclarerObject(method)}
        {Tcl_Obj * Tcl_MethodName(method)}
        {int Tcl_MethodIsPublic(method)}
        {int Tcl_MethodIsPrivate(method)}
        {int Tcl_MethodIsType(method, methodTypePtr, clientDataPtr)}
        {int Tcl_MethodIsType2(method, methodType2Ptr, clientDataPtr)}
        {int Tcl_ObjectContextInvokeNext(interp, context, objc, objv, skip)}
        {int Tcl_ObjectContextIsFiltering(context)}
        {Tcl_Method Tcl_ObjectContextMethod(context)}
        {Tcl_ObjectContextObject(context)}
        {Tcl_Size Tcl_ObjectContextSkippedArgs(context)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (50x in dieser Page)}
    }}
    {title "See also" type list content {
        {Class(3)}
        {NRE(3)}
        {oo::class(n)}
        {oo::define(n)}
        {oo::object(n)}
    }}
}
