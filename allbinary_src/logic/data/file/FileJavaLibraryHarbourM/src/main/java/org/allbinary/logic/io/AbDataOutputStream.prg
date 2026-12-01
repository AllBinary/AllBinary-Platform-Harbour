// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS AbDataOutputStream INHERIT DataOutputStream
   METHOD initFields_AbDataOutputStream()
   METHOD jinit_AbDataOutputStream_1(l_out)
ENDCLASS

CREATE CLASS AbDataOutputStream_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbDataOutputStream_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbDataOutputStream_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbDataOutputStream_jstatics
   RETURN Self

METHOD initFields_AbDataOutputStream() CLASS AbDataOutputStream
   AbDataOutputStream_jcls()
   RETURN Self

    
METHOD jinit_AbDataOutputStream_1(l_out) CLASS AbDataOutputStream
        ::DataOutputStream:jinit_DataOutputStream_1( l_out )
        ::initFields_AbDataOutputStream()
   RETURN Self



