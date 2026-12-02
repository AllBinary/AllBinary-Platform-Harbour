// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.directory
#include "hbclass.ch"

CREATE CLASS DirectoryOrIncludeFileExtensionA_4f1e99bee3 INHERIT IncludeFileExtensionsBooleanFileVisitor
   VAR f_trackedStrings
   VAR f_gitProcessHelper
   VAR f_includesString
   MESSAGE initFields_DirectoryOrIncludeFil_8afd3d1ab7 METHOD jm1()
   MESSAGE jinit_DirectoryOrIncludeFileExte_6d2c015890 METHOD jm2(l_filterStringBasicArrayList)
   MESSAGE jinit_DirectoryOrIncludeFileExte_6d2c015891 METHOD jm3(l_filterStringBasicArrayList, l_includesString)
   METHOD visit_1_AbFile(l_file)
   METHOD visit_2(l_file, l_fileNameString)
   METHOD visit_1_Any(a1)
   METHOD visit_1(a1)
ENDCLASS

CREATE CLASS DirectoryOrIncludeFileExtensionA_4f1e99bee3_jstatics
   METHOD jclinit()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION DirectoryOrIncludeFileExtensionA_4f1e99bee3_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DirectoryOrIncludeFileExtensionA_4f1e99bee3_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DirectoryOrIncludeFileExtensionA_4f1e99bee3_jstatics
   RETURN Self

METHOD jm1() CLASS DirectoryOrIncludeFileExtensionA_4f1e99bee3
   DirectoryOrIncludeFileExtensionA_4f1e99bee3_jcls()
    ::f_trackedStrings := TrackedStrings_jcls():getInstance_0()
    ::f_gitProcessHelper := GitProcessHelper_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_filterStringBasicArrayList) CLASS DirectoryOrIncludeFileExtensionA_4f1e99bee3
        ::IncludeFileExtensionsBooleanFileVisitor:jinit_IncludeFileExtensionsBoole_5620cd98aa( l_filterStringBasicArrayList )
        ::initFields_DirectoryOrIncludeFil_8afd3d1ab7()
        Self:f_includesString := NIL
   RETURN Self

    
METHOD jm3(l_filterStringBasicArrayList, l_includesString) CLASS DirectoryOrIncludeFileExtensionA_4f1e99bee3
        ::IncludeFileExtensionsBooleanFileVisitor:jinit_IncludeFileExtensionsBoole_5620cd98aa( l_filterStringBasicArrayList )
        ::initFields_DirectoryOrIncludeFil_8afd3d1ab7()
        Self:f_includesString := l_includesString
   RETURN Self

    
METHOD visit_1_AbFile(l_file) CLASS DirectoryOrIncludeFileExtensionA_4f1e99bee3
        IF l_file:isDirectory_0()
            RETURN .T.
        ENDIF
        IF ( ( Self:f_includesString == NIL ) .OR. ( l_file:getAbsolutePath_0():indexOf_1( Self:f_includesString ) >= 0 ) )
            RETURN ::IncludeFileExtensionsBooleanFileVisitor:visit_1_AbFile( l_file )
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD visit_2(l_file, l_fileNameString) CLASS DirectoryOrIncludeFileExtensionA_4f1e99bee3
   LOCAL l_filePath
        l_filePath := l_file:getPath_0()
        IF ::IncludeFileExtensionsBooleanFileVisitor:visit_2( l_file, l_fileNameString )
            IF ( ! (( ( l_filePath:contains_1( Self:f_trackedStrings:f_APPLICATION ) .OR. l_filePath:contains_1( Self:f_trackedStrings:f_APP ) ) .OR. l_filePath:contains_1( Self:f_trackedStrings:f_HTML_TEMP ) )) )
                IF ( ! (( l_filePath:contains_1( Self:f_trackedStrings:f_TARGET_PATH_WINDOWS ) .OR. l_filePath:contains_1( Self:f_trackedStrings:f_TARGET_PATH_UNIX ) )) )
                    IF Self:f_gitProcessHelper:isTracked_1( l_file )
                        RETURN .T.
                    ELSE
                    ENDIF
                ELSE
                ENDIF
            ELSE
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD main_1(l_args) CLASS DirectoryOrIncludeFileExtensionA_4f1e99bee3_jstatics
   LOCAL l_commonFileStrings, l_list, l_filePath, l_result
        l_commonFileStrings := CommonDataFileStrings_jcls():getInstance_0()
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_list:add_1( l_commonFileStrings:f_JAVA )
        l_filePath := e"G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java"
        l_result := DirectoryOrIncludeFileExtensionA_4f1e99bee3():jinit_DirectoryOrIncludeFileExte_6d2c015890( l_list ):visit_1( AbFile_jcls():createAbFileFromRawPath_1( l_filePath ) )
        System_jcls():f_out:println_1( ( ( l_filePath + e" is Tracked: " ) + JR_BoolString( l_result ) ) )
    RETURN NIL


METHOD visit_1_Any(a1) CLASS DirectoryOrIncludeFileExtensionA_4f1e99bee3
    RETURN __objSendMsg( ::IncludeFileExtensionsBooleanFileVisitor, "visit_1_Any", a1 )

METHOD visit_1(a1) CLASS DirectoryOrIncludeFileExtensionA_4f1e99bee3
    IF JR_IsA(a1, "AbFile")
        RETURN ::visit_1_AbFile(a1)
    ENDIF
    RETURN ::visit_1_Any(a1)


