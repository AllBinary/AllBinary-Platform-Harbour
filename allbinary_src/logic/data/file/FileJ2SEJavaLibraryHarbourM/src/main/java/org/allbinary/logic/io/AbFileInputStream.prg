// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS AbFileInputStream INHERIT FileInputStream
   METHOD initFields_AbFileInputStream()
   METHOD jinit_AbFileInputStream_1(l_name)
ENDCLASS

CREATE CLASS AbFileInputStream_jstatics
   METHOD jclinit()
   METHOD createFromAbFile_1(l_file)
   METHOD createFromFile_1(l_file)
ENDCLASS

FUNCTION AbFileInputStream_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFileInputStream_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFileInputStream_jstatics
   RETURN Self

METHOD initFields_AbFileInputStream() CLASS AbFileInputStream
   AbFileInputStream_jcls()
   RETURN Self

    
METHOD jinit_AbFileInputStream_1(l_name) CLASS AbFileInputStream
        ::FileInputStream:jinit_FileInputStream_1( l_name )
        ::initFields_AbFileInputStream()
   RETURN Self

    
METHOD createFromAbFile_1(l_file) CLASS AbFileInputStream_jstatics
        RETURN AbFileInputStream():jinit_AbFileInputStream_1( AbFileNativeUtil_jcls():get_1( l_file ):getPath_0() )

    
METHOD createFromFile_1(l_file) CLASS AbFileInputStream_jstatics
        RETURN AbFileInputStream():jinit_AbFileInputStream_1( l_file:getPath_0() )



