// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.transaction
#include "hbclass.ch"

CREATE CLASS PaymentTransactionData INHERIT JObject
   METHOD initFields_PaymentTransactionData()
   METHOD jinit_PaymentTransactionData_0()
ENDCLASS

CREATE CLASS PaymentTransactionData_jstatics
   VAR f_NAME INIT e"PAYMENTTRANSACTION_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentTransactionData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionData_jstatics
   RETURN Self

METHOD initFields_PaymentTransactionData() CLASS PaymentTransactionData
   PaymentTransactionData_jcls()
   RETURN Self

    
METHOD jinit_PaymentTransactionData_0() CLASS PaymentTransactionData
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentTransactionData()
   RETURN Self



