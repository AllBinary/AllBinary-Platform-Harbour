// Generated Code Do Not Modify
// package org.osgi.framework
#include "hbclass.ch"

CREATE CLASS InvalidSyntaxException INHERIT Exception
   METHOD initFields_InvalidSyntaxException()
   METHOD jinit_InvalidSyntaxException_0()
ENDCLASS

CREATE CLASS InvalidSyntaxException_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InvalidSyntaxException_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InvalidSyntaxException_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InvalidSyntaxException_jstatics
   RETURN Self

METHOD initFields_InvalidSyntaxException() CLASS InvalidSyntaxException
   InvalidSyntaxException_jcls()
   RETURN Self

METHOD jinit_InvalidSyntaxException_0() CLASS InvalidSyntaxException
   ::Exception:jinit_Exception_0()
   ::initFields_InvalidSyntaxException()
   RETURN Self



