// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS AbFileOutputStream INHERIT FileOutputStream
   METHOD initFields_AbFileOutputStream()
   METHOD jinit_AbFileOutputStream_2(l_name, l_append)
ENDCLASS

CREATE CLASS AbFileOutputStream_jstatics
   METHOD jclinit()
   METHOD createFromAbFile_1(l_file)
   METHOD createFromAbFileAppend_2(l_file, l_append)
   METHOD createFromFilePath_1(l_name)
   METHOD createFromFilePathAppend_2(l_name, l_append)
ENDCLASS

FUNCTION AbFileOutputStream_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFileOutputStream_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFileOutputStream_jstatics
   RETURN Self

METHOD initFields_AbFileOutputStream() CLASS AbFileOutputStream
   AbFileOutputStream_jcls()
   RETURN Self

    
METHOD createFromAbFile_1(l_file) CLASS AbFileOutputStream_jstatics
        RETURN AbFileOutputStream():jinit_AbFileOutputStream_2( l_file:getPath_0(), .F. )

    
METHOD createFromAbFileAppend_2(l_file, l_append) CLASS AbFileOutputStream_jstatics
        RETURN AbFileOutputStream():jinit_AbFileOutputStream_2( l_file:getPath_0(), l_append )

    
METHOD createFromFilePath_1(l_name) CLASS AbFileOutputStream_jstatics
        RETURN AbFileOutputStream():jinit_AbFileOutputStream_2( l_name, .F. )

    
METHOD createFromFilePathAppend_2(l_name, l_append) CLASS AbFileOutputStream_jstatics
        RETURN AbFileOutputStream():jinit_AbFileOutputStream_2( l_name, l_append )

    
METHOD jinit_AbFileOutputStream_2(l_name, l_append) CLASS AbFileOutputStream
        ::FileOutputStream:jinit_FileOutputStream_2( l_name, l_append )
        ::initFields_AbFileOutputStream()
   RETURN Self



