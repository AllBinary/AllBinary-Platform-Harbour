// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.visitor
#include "hbclass.ch"

CREATE CLASS ExcludeFileExtensionsBooleanFileVisitor INHERIT BooleanFileVisitor
   MESSAGE initFields_ExcludeFileExtensions_dd46cec103 METHOD jm1()
   MESSAGE jinit_ExcludeFileExtensionsBoole_d35578555c METHOD jm2(l_filterStringBasicArrayList)
   METHOD visit_1_AbFile(l_file)
   METHOD visit_2(l_file, l_fileNameString)
   METHOD visit_1_Any(a1)
   METHOD visit_1(a1)
ENDCLASS

CREATE CLASS ExcludeFileExtensionsBooleanFileVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ExcludeFileExtensionsBooleanFileVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ExcludeFileExtensionsBooleanFileVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ExcludeFileExtensionsBooleanFileVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS ExcludeFileExtensionsBooleanFileVisitor
   ExcludeFileExtensionsBooleanFileVisitor_jcls()
   RETURN Self

    
METHOD jm2(l_filterStringBasicArrayList) CLASS ExcludeFileExtensionsBooleanFileVisitor
        ::BooleanFileVisitor:jinit_BooleanFileVisitor_1( l_filterStringBasicArrayList )
        ::initFields_ExcludeFileExtensions_dd46cec103()
   RETURN Self

    
METHOD visit_1_AbFile(l_file) CLASS ExcludeFileExtensionsBooleanFileVisitor
        IF ( ::getFilterStringBasicArrayList_0():size_0() == 0 )
            RETURN .T.
        ENDIF
        RETURN ::BooleanFileVisitor:visit_1_AbFile( l_file )

    
METHOD visit_2(l_file, l_fileNameString) CLASS ExcludeFileExtensionsBooleanFileVisitor
   LOCAL l_fileNameAndExtension, l_startIndex, l_fileName
        l_fileNameAndExtension := l_file:getPath_0()
        IF ( l_fileNameAndExtension:length_0() > l_fileNameString:length_0() )
            l_startIndex := JR_I32( l_fileNameAndExtension:length_0() - l_fileNameString:length_0() )
            l_fileName := l_fileNameAndExtension:substring_1( l_startIndex )
            IF ( l_fileName:compareTo_1( l_fileNameString ) == 0 )
                RETURN .F.
            ENDIF
        ENDIF
        RETURN .T.


METHOD visit_1_Any(a1) CLASS ExcludeFileExtensionsBooleanFileVisitor
    RETURN __objSendMsg( ::BooleanFileVisitor, "visit_1_Any", a1 )

METHOD visit_1(a1) CLASS ExcludeFileExtensionsBooleanFileVisitor
    IF JR_IsA(a1, "AbFile")
        RETURN ::visit_1_AbFile(a1)
    ENDIF
    RETURN ::visit_1_Any(a1)


