// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.visitor
#include "hbclass.ch"

CREATE CLASS IncludeFileExtensionsBooleanFileVisitor INHERIT BooleanFileVisitor
   MESSAGE initFields_IncludeFileExtensions_5a9d987fd1 METHOD jm1()
   MESSAGE jinit_IncludeFileExtensionsBoole_5620cd98aa METHOD jm2(l_filterStringBasicArrayList)
   METHOD visit_1_AbFile(l_file)
   METHOD visit_2(l_file, l_fileNameString)
   METHOD visit_1_Any(a1)
   METHOD visit_1(a1)
ENDCLASS

CREATE CLASS IncludeFileExtensionsBooleanFileVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IncludeFileExtensionsBooleanFileVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IncludeFileExtensionsBooleanFileVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IncludeFileExtensionsBooleanFileVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS IncludeFileExtensionsBooleanFileVisitor
   IncludeFileExtensionsBooleanFileVisitor_jcls()
   RETURN Self

    
METHOD jm2(l_filterStringBasicArrayList) CLASS IncludeFileExtensionsBooleanFileVisitor
        ::BooleanFileVisitor:jinit_BooleanFileVisitor_1( l_filterStringBasicArrayList )
        ::initFields_IncludeFileExtensions_5a9d987fd1()
   RETURN Self

    
METHOD visit_1_AbFile(l_file) CLASS IncludeFileExtensionsBooleanFileVisitor
        IF ( ::getFilterStringBasicArrayList_0():size_0() == 0 )
            RETURN .F.
        ENDIF
        RETURN ::BooleanFileVisitor:visit_1_AbFile( l_file )

    
METHOD visit_2(l_file, l_fileNameString) CLASS IncludeFileExtensionsBooleanFileVisitor
   LOCAL l_fileNameAndExtension, l_startIndex, l_fileName
        l_fileNameAndExtension := l_file:getPath_0()
        IF ( l_fileNameAndExtension:length_0() > l_fileNameString:length_0() )
            l_startIndex := JR_I32( l_fileNameAndExtension:length_0() - l_fileNameString:length_0() )
            l_fileName := l_fileNameAndExtension:substring_1( l_startIndex )
            IF ( l_fileName:compareTo_1( l_fileNameString ) == 0 )
                RETURN .T.
            ENDIF
        ENDIF
        RETURN .F.


METHOD visit_1_Any(a1) CLASS IncludeFileExtensionsBooleanFileVisitor
    RETURN __objSendMsg( ::BooleanFileVisitor, "visit_1_Any", a1 )

METHOD visit_1(a1) CLASS IncludeFileExtensionsBooleanFileVisitor
    IF JR_IsA(a1, "AbFile")
        RETURN ::visit_1_AbFile(a1)
    ENDIF
    RETURN ::visit_1_Any(a1)


