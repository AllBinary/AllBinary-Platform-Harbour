// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.directory
#include "hbclass.ch"

CREATE CLASS DirectoryBooleanFileVisitor INHERIT JObject
   MESSAGE initFields_DirectoryBooleanFileVisitor METHOD jm1()
   METHOD jifaces()
   METHOD jinit_DirectoryBooleanFileVisitor_0()
   METHOD visit_1_Any(l_anyType)
   METHOD visit_1_AbFile(l_file)
   METHOD visit_1(a1)
ENDCLASS

CREATE CLASS DirectoryBooleanFileVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DirectoryBooleanFileVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DirectoryBooleanFileVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DirectoryBooleanFileVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS DirectoryBooleanFileVisitor
   DirectoryBooleanFileVisitor_jcls()
   RETURN Self

METHOD jifaces() CLASS DirectoryBooleanFileVisitor
   RETURN " VisitorInterface " + ::JObject:jifaces()

    
METHOD jinit_DirectoryBooleanFileVisitor_0() CLASS DirectoryBooleanFileVisitor
   ::JObject:jinit_JObject_0()
   ::initFields_DirectoryBooleanFileVisitor()
   RETURN Self

    
METHOD visit_1_Any(l_anyType) CLASS DirectoryBooleanFileVisitor
        RETURN ::visit_1( l_anyType )

    
METHOD visit_1_AbFile(l_file) CLASS DirectoryBooleanFileVisitor
        IF l_file:isDirectory_0()
            RETURN .T.
        ENDIF
        RETURN .F.


METHOD visit_1(a1) CLASS DirectoryBooleanFileVisitor
    IF JR_IsA(a1, "AbFile")
        RETURN ::visit_1_AbFile(a1)
    ENDIF
    RETURN ::visit_1_Any(a1)


