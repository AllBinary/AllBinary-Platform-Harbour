// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewaysData INHERIT JObject
   METHOD initFields_PaymentGatewaysData()
   METHOD jinit_PaymentGatewaysData_0()
ENDCLASS

CREATE CLASS PaymentGatewaysData_jstatics
   VAR f_NAME INIT e"PAYMENTGATEWAYS_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewaysData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewaysData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewaysData_jstatics
   RETURN Self

METHOD initFields_PaymentGatewaysData() CLASS PaymentGatewaysData
   PaymentGatewaysData_jcls()
   RETURN Self

    
METHOD jinit_PaymentGatewaysData_0() CLASS PaymentGatewaysData
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentGatewaysData()
   RETURN Self



