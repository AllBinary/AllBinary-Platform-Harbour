// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS AbFileLocalInputStream INHERIT AbFileInputStream
   METHOD initFields_AbFileLocalInputStream()
   METHOD jinit_AbFileLocalInputStream_1(l_file)
ENDCLASS

CREATE CLASS AbFileLocalInputStream_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbFileLocalInputStream_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFileLocalInputStream_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFileLocalInputStream_jstatics
   RETURN Self

METHOD initFields_AbFileLocalInputStream() CLASS AbFileLocalInputStream
   AbFileLocalInputStream_jcls()
   RETURN Self

    
METHOD jinit_AbFileLocalInputStream_1(l_file) CLASS AbFileLocalInputStream
        ::AbFileInputStream:jinit_AbFileInputStream_1( AbFileNativeUtil_jcls():get_1( l_file ):getPath_0() )
        ::initFields_AbFileLocalInputStream()
   RETURN Self



