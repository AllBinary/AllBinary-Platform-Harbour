// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.directory
#include "hbclass.ch"

CREATE CLASS DirectoryFileVisitor INHERIT JObject
   METHOD initFields_DirectoryFileVisitor()
   METHOD jifaces()
   METHOD jinit_DirectoryFileVisitor_0()
   METHOD accept_1(l_arg0)
   METHOD visit_1(l_anyType)
ENDCLASS

CREATE CLASS DirectoryFileVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DirectoryFileVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DirectoryFileVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DirectoryFileVisitor_jstatics
   RETURN Self

METHOD initFields_DirectoryFileVisitor() CLASS DirectoryFileVisitor
   DirectoryFileVisitor_jcls()
   RETURN Self

METHOD jifaces() CLASS DirectoryFileVisitor
   RETURN " VisitorInterface FileFilter " + ::JObject:jifaces()

    
METHOD jinit_DirectoryFileVisitor_0() CLASS DirectoryFileVisitor
   ::JObject:jinit_JObject_0()
   ::initFields_DirectoryFileVisitor()
   RETURN Self

    
METHOD accept_1(l_arg0) CLASS DirectoryFileVisitor
        RETURN (::visit_1( l_arg0 )):booleanValue_0()

    
METHOD visit_1(l_anyType) CLASS DirectoryFileVisitor
   LOCAL l_file, l_index, l_aFile
        l_file := l_anyType
        l_index := 1
        l_aFile := l_file:getParentFile_0()
        DO WHILE ( (( l_aFile := l_aFile:getParentFile_0() )) != NIL )
            l_index++
        ENDDO
        IF ( l_file:isDirectory_0() .AND. ( l_index < 5 ) )
            RETURN .T.
        ENDIF
        RETURN .F.



