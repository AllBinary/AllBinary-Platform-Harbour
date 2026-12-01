// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.processor
#include "hbclass.ch"

CREATE CLASS PaymentProcessorInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_PaymentProcessorInterface_0()
   METHOD process_0()
ENDCLASS

CREATE CLASS PaymentProcessorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentProcessorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentProcessorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentProcessorInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS PaymentProcessorInterface
   RETURN " DomNodeInterface " + ::JObject:jifaces()

METHOD jinit_PaymentProcessorInterface_0() CLASS PaymentProcessorInterface
   RETURN Self

    
METHOD process_0() CLASS PaymentProcessorInterface
   Break( JR_AbstractMethod( "process" ) )
   RETURN NIL



