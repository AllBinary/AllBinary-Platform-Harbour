// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.transaction
#include "hbclass.ch"

CREATE CLASS PaymentTransactionInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_PaymentTransactionInterface_0()
   METHOD getOrderHistory_0()
ENDCLASS

CREATE CLASS PaymentTransactionInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentTransactionInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS PaymentTransactionInterface
   RETURN " TableMappingInterface DomNodeInterface " + ::JObject:jifaces()

METHOD jinit_PaymentTransactionInterface_0() CLASS PaymentTransactionInterface
   RETURN Self

    
METHOD getOrderHistory_0() CLASS PaymentTransactionInterface
   Break( JR_AbstractMethod( "getOrderHistory" ) )
   RETURN NIL



