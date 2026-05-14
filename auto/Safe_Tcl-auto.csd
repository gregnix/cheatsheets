# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Safe_Tcl -- Cheat Sheet"
subtitle "Creating and manipulating safe interpreters"
sections {
    {title "Synopsis" type code content {
        {::safe::interpCreate ?child? ?options...?
::safe::interpInit child ?options...?
::safe::interpConfigure child ?options...?
::safe::interpDelete child
::safe::interpAddToAccessPath child directory
::safe::interpFindInAccessPath child directory
::safe::setSyncMode ?newValue?
::safe::setLogCmd ?cmd arg...?
?-accessPath pathList?
?-autoPath pathList?
?-statics boolean?
?-noStatics?
?-nested boolean?
?-nestedLoadOk?
?-deleteHook script?}
    }}
    {title "See also" type list content {
        {interp(n)}
        {library(n)}
        {load(n)}
        {package(n)}
        {pkg_mkIndex(n)}
        {source(n)}
        {tm(n)}
        {unknown(n)}
    }}
}
