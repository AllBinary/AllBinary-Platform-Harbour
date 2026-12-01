// Generated Code Do Not Modify
// package org.allbinary.business.init
#include "hbclass.ch"

CREATE CLASS InitException INHERIT Exception
   METHOD initFields_InitException()
   METHOD jinit_InitException_0()
   METHOD jinit_InitException_1(l_msg)
ENDCLASS

CREATE CLASS InitException_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitException_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitException_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitException_jstatics
   RETURN Self

METHOD initFields_InitException() CLASS InitException
   InitException_jcls()
   RETURN Self

    
METHOD jinit_InitException_0() CLASS InitException
   ::Exception:jinit_Exception_0()
   ::initFields_InitException()
   RETURN Self

    
METHOD jinit_InitException_1(l_msg) CLASS InitException
        ::Exception:jinit_Exception_1( l_msg )
        ::initFields_InitException()
   RETURN Self



