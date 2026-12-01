// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.transaction
#include "hbclass.ch"

CREATE CLASS PaymentTransactionKeys INHERIT JObject
   VAR f_key
   METHOD initFields_PaymentTransactionKeys()
   METHOD jinit_PaymentTransactionKeys_1(l_value)
   METHOD toString_0()
ENDCLASS

CREATE CLASS PaymentTransactionKeys_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentTransactionKeys_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionKeys_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionKeys_jstatics
   RETURN Self

METHOD initFields_PaymentTransactionKeys() CLASS PaymentTransactionKeys
   PaymentTransactionKeys_jcls()
   RETURN Self

    
METHOD jinit_PaymentTransactionKeys_1(l_value) CLASS PaymentTransactionKeys
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentTransactionKeys()
        Self:f_key := l_value
   RETURN Self

    
METHOD toString_0() CLASS PaymentTransactionKeys
        RETURN Self:f_key



