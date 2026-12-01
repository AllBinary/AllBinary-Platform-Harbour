// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS AbDataInputStream INHERIT DataInputStream
   METHOD initFields_AbDataInputStream()
   METHOD jinit_AbDataInputStream_1(l_out)
ENDCLASS

CREATE CLASS AbDataInputStream_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbDataInputStream_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbDataInputStream_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbDataInputStream_jstatics
   RETURN Self

METHOD initFields_AbDataInputStream() CLASS AbDataInputStream
   AbDataInputStream_jcls()
   RETURN Self

    
METHOD jinit_AbDataInputStream_1(l_out) CLASS AbDataInputStream
        ::DataInputStream:jinit_DataInputStream_1( l_out )
        ::initFields_AbDataInputStream()
   RETURN Self



