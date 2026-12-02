// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.directory
#include "hbclass.ch"

CREATE CLASS DirectoryOrIncludeFileExtensionB_b9132963b0 INHERIT IncludeFileExtensionsBooleanFileVisitor
   VAR f_includesString
   MESSAGE initFields_DirectoryOrIncludeFil_9977c1b884 METHOD jm1()
   MESSAGE jinit_DirectoryOrIncludeFileExte_806f471bdd METHOD jm2(l_filterStringBasicArrayList)
   MESSAGE jinit_DirectoryOrIncludeFileExte_806f471bde METHOD jm3(l_filterStringBasicArrayList, l_includesString)
   METHOD visit_1_AbFile(l_file)
   METHOD visit_1_Any(a1)
   METHOD visit_1(a1)
ENDCLASS

CREATE CLASS DirectoryOrIncludeFileExtensionB_b9132963b0_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DirectoryOrIncludeFileExtensionB_b9132963b0_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DirectoryOrIncludeFileExtensionB_b9132963b0_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DirectoryOrIncludeFileExtensionB_b9132963b0_jstatics
   RETURN Self

METHOD jm1() CLASS DirectoryOrIncludeFileExtensionB_b9132963b0
   DirectoryOrIncludeFileExtensionB_b9132963b0_jcls()
   RETURN Self

    
METHOD jm2(l_filterStringBasicArrayList) CLASS DirectoryOrIncludeFileExtensionB_b9132963b0
        ::IncludeFileExtensionsBooleanFileVisitor:jinit_IncludeFileExtensionsBoole_5620cd98aa( l_filterStringBasicArrayList )
        ::initFields_DirectoryOrIncludeFil_9977c1b884()
        Self:f_includesString := NIL
   RETURN Self

    
METHOD jm3(l_filterStringBasicArrayList, l_includesString) CLASS DirectoryOrIncludeFileExtensionB_b9132963b0
        ::IncludeFileExtensionsBooleanFileVisitor:jinit_IncludeFileExtensionsBoole_5620cd98aa( l_filterStringBasicArrayList )
        ::initFields_DirectoryOrIncludeFil_9977c1b884()
        Self:f_includesString := l_includesString
   RETURN Self

    
METHOD visit_1_AbFile(l_file) CLASS DirectoryOrIncludeFileExtensionB_b9132963b0
        IF l_file:isDirectory_0()
            RETURN .T.
        ENDIF
        IF ( ( Self:f_includesString == NIL ) .OR. ( l_file:getAbsolutePath_0():indexOf_1( Self:f_includesString ) >= 0 ) )
            RETURN ::IncludeFileExtensionsBooleanFileVisitor:visit_1_AbFile( l_file )
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL


METHOD visit_1_Any(a1) CLASS DirectoryOrIncludeFileExtensionB_b9132963b0
    RETURN __objSendMsg( ::IncludeFileExtensionsBooleanFileVisitor, "visit_1_Any", a1 )

METHOD visit_1(a1) CLASS DirectoryOrIncludeFileExtensionB_b9132963b0
    IF JR_IsA(a1, "AbFile")
        RETURN ::visit_1_AbFile(a1)
    ENDIF
    RETURN ::visit_1_Any(a1)


