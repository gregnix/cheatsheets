# AUTO-GENERATED -- do not edit
# Generated: 2026-05-12 by tcltk-manindex/tools/sync-to-cheatsheets.tcl
# Quelle: TIP-700-Manpages -> SQLite-Index -> .csd
# Wenn du diese Datei manuell pflegen willst, kopiere sie nach ../<name>.csd
#
title    "Filesystem -- Cheat Sheet"
subtitle "procedures to interact with any filesystem"
sections {
    {title "Synopsis" type code content {
        {int Tcl_FSRegister(clientData, fsPtr)}
        {int Tcl_FSUnregister(fsPtr)}
        {void * Tcl_FSData(fsPtr)}
        {Tcl_FSMountsChanged(fsPtr)}
        {const Tcl_Filesystem * Tcl_FSGetFileSystemForPath(pathPtr)}
        {Tcl_PathType Tcl_FSGetPathType(pathPtr)}
        {int Tcl_FSCopyFile(srcPathPtr, destPathPtr)}
        {int Tcl_FSCopyDirectory(srcPathPtr, destPathPtr, errorPtr)}
        {int Tcl_FSCreateDirectory(pathPtr)}
        {int Tcl_FSDeleteFile(pathPtr)}
        {int Tcl_FSRemoveDirectory(pathPtr, recursive, errorPtr)}
        {int Tcl_FSRenameFile(srcPathPtr, destPathPtr)}
        {Tcl_Obj * Tcl_FSListVolumes(void)}
        {int Tcl_FSEvalFileEx(interp, pathPtr, encodingName)}
        {int Tcl_FSEvalFile(interp, pathPtr)}
        {int Tcl_FSLoadFile(interp, pathPtr, sym1, sym2, proc1Ptr, proc2Ptr, loadHandlePtr, unloadProcPtr)}
        {int Tcl_FSUnloadFile(interp, loadHandle)}
        {int Tcl_FSMatchInDirectory(interp, resultPtr, pathPtr, pattern, types)}
        {Tcl_Obj * Tcl_FSLink(linkNamePtr, toPtr, linkAction)}
        {int Tcl_FSLstat(pathPtr, statPtr)}
        {int Tcl_FSUtime(pathPtr, tval)}
        {int Tcl_FSFileAttrsGet(interp, index, pathPtr, objPtrRef)}
        {int Tcl_FSFileAttrsSet(interp, index, pathPtr, objPtr)}
        {const char *const * Tcl_FSFileAttrStrings(pathPtr, objPtrRef)}
        {int Tcl_FSStat(pathPtr, statPtr)}
        {int Tcl_FSAccess(pathPtr, mode)}
        {Tcl_Channel Tcl_FSOpenFileChannel(interp, pathPtr, modeString, permissions)}
        {Tcl_Obj * Tcl_FSGetCwd(interp)}
        {int Tcl_FSChdir(pathPtr)}
        {Tcl_Obj * Tcl_FSPathSeparator(pathPtr)}
        {Tcl_Obj * Tcl_FSJoinPath(listObj, elements)}
        {Tcl_Obj * Tcl_FSSplitPath(pathPtr, lenPtr)}
        {int Tcl_FSEqualPaths(firstPtr, secondPtr)}
        {Tcl_Obj * Tcl_FSGetNormalizedPath(interp, pathPtr)}
        {Tcl_Obj * Tcl_FSJoinToPath(basePtr, objc, objv)}
        {int Tcl_FSConvertToPathType(interp, pathPtr)}
        {void * Tcl_FSGetInternalRep(pathPtr, fsPtr)}
        {Tcl_Obj * Tcl_FSGetTranslatedPath(interp, pathPtr)}
        {const char * Tcl_FSGetTranslatedStringPath(interp, pathPtr)}
        {Tcl_Obj * Tcl_FSNewNativePath(fsPtr, clientData)}
        {const void * Tcl_FSGetNativePath(pathPtr)}
        {Tcl_Obj * Tcl_FSFileSystemInfo(pathPtr)}
        {int Tcl_FSTildeExpand(interp, pathStr, dsPtr)}
        {Tcl_StatBuf * Tcl_AllocStatBuf()}
        {long long Tcl_GetAccessTimeFromStat(statPtr)}
        {unsigned Tcl_GetBlockSizeFromStat(statPtr)}
        {unsigned long long Tcl_GetBlocksFromStat(statPtr)}
        {long long Tcl_GetChangeTimeFromStat(statPtr)}
        {int Tcl_GetDeviceTypeFromStat(statPtr)}
        {unsigned Tcl_GetFSDeviceFromStat(statPtr)}
        {unsigned Tcl_GetFSInodeFromStat(statPtr)}
        {int Tcl_GetGroupIdFromStat(statPtr)}
        {int Tcl_GetLinkCountFromStat(statPtr)}
        {unsigned Tcl_GetModeFromStat(statPtr)}
        {long long Tcl_GetModificationTimeFromStat(statPtr)}
        {unsigned long long Tcl_GetSizeFromStat(statPtr)}
        {int Tcl_GetUserIdFromStat(statPtr)}
    }}
    {title "Span-Klassen in dieser Page" type list content {
        {.cargs -- C-Funktions-Argumente (107x in dieser Page)}
    }}
    {title "See also" type list content {
        {cd(n)}
        {file(n)}
        {filename(n)}
        {load(n)}
        {open(n)}
        {pwd(n)}
        {source(n)}
        {unload(n)}
    }}
}
