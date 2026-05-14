# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Tcl_Class -- Cheat Sheet"
subtitle "manipulate objects and classes"
sections {
    {title "Synopsis" type code content {
        {Tcl_Object Tcl_GetObjectFromObj(interp, objPtr)}
        {Tcl_Object Tcl_GetClassAsObject(class)}
        {Tcl_Class Tcl_GetObjectAsClass(object)}
        {Tcl_Obj * Tcl_GetObjectName(interp, object)}
        {Tcl_Command Tcl_GetObjectCommand(object)}
        {Tcl_Namespace * Tcl_GetObjectNamespace(object)}
        {Tcl_Object Tcl_NewObjectInstance(interp, class, name, nsName, objc, objv, skip)}
        {Tcl_Object Tcl_CopyObjectInstance(interp, object, name, nsName)}
        {int Tcl_ObjectDeleted(object)}
        {void * Tcl_ObjectGetMetadata(object, metaTypePtr)}
        {Tcl_ObjectSetMetadata(object, metaTypePtr, metadata)}
        {void * Tcl_ClassGetMetadata(class, metaTypePtr)}
        {Tcl_ClassSetMetadata(class, metaTypePtr, metadata)}
        {Tcl_ObjectMapMethodNameProc Tcl_ObjectGetMethodNameMapper(object)}
        {Tcl_ObjectSetMethodNameMapper(object, methodNameMapper)}
        {Tcl_Class Tcl_GetClassOfObject(object)}
        {Tcl_Obj * Tcl_GetObjectClassName(interp, object)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (36x in dieser Page)}
    }}
    {title "See also" type list content {
        {Method(3)}
        {oo::class(n)}
        {oo::copy(n)}
        {oo::define(n)}
        {oo::object(n)}
    }}
}
