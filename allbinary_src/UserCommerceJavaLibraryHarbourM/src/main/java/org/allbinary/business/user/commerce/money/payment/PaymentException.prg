// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment
#include "hbclass.ch"

CREATE CLASS PaymentException INHERIT Exception
   METHOD initFields_PaymentException()
   METHOD jinit_PaymentException_1(l_error)
ENDCLASS

CREATE CLASS PaymentException_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentException_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentException_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentException_jstatics
   RETURN Self

METHOD initFields_PaymentException() CLASS PaymentException
   PaymentException_jcls()
   RETURN Self

    
METHOD jinit_PaymentException_1(l_error) CLASS PaymentException
        ::Exception:jinit_Exception_1( l_error )
        ::initFields_PaymentException()
   RETURN Self



