// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money
#include "hbclass.ch"

CREATE CLASS MoneyException INHERIT Exception
   METHOD initFields_MoneyException()
   METHOD jinit_MoneyException_0()
ENDCLASS

CREATE CLASS MoneyException_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MoneyException_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MoneyException_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MoneyException_jstatics
   RETURN Self

METHOD initFields_MoneyException() CLASS MoneyException
   MoneyException_jcls()
   RETURN Self

    
METHOD jinit_MoneyException_0() CLASS MoneyException
   ::Exception:jinit_Exception_0()
   ::initFields_MoneyException()
   RETURN Self



