// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS FileFactory INHERIT JObject
   METHOD initFields_FileFactory()
   METHOD jinit_FileFactory_0()
   METHOD getInstance_1(l_filePath)
   METHOD getInstance_2(l_file, l_childFilePath)
   METHOD isFile_1(l_path)
ENDCLASS

CREATE CLASS FileFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FileFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileFactory_jstatics
    ::f_instance := FileFactory():jinit_FileFactory_0()
   RETURN Self

METHOD initFields_FileFactory() CLASS FileFactory
   FileFactory_jcls()
   RETURN Self

METHOD jinit_FileFactory_0() CLASS FileFactory
   ::JObject:jinit_JObject_0()
   ::initFields_FileFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS FileFactory_jstatics
        RETURN FileFactory_jcls():f_instance

    
METHOD getInstance_1(l_filePath) CLASS FileFactory
        RETURN AbFile_jcls():createAbFileFromRawPath_1( l_filePath )

    
METHOD getInstance_2(l_file, l_childFilePath) CLASS FileFactory
        RETURN AbFile_jcls():createAbFileWithChild_2( l_file, l_childFilePath )

    
METHOD isFile_1(l_path) CLASS FileFactory
   LOCAL l_file
        l_file := AbFile_jcls():createAbFile_1( l_path )
        IF l_file:exists_0()
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



