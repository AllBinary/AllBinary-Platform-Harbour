// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayMapping INHERIT JObject
   VAR f_paymentGatewayInterface
   METHOD initFields_PaymentGatewayMapping()
   METHOD jifaces()
   METHOD jinit_PaymentGatewayMapping_1(l_paymentGatewayInterface)
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD getKey_0()
ENDCLASS

CREATE CLASS PaymentGatewayMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayMapping_jstatics
   RETURN Self

METHOD initFields_PaymentGatewayMapping() CLASS PaymentGatewayMapping
   PaymentGatewayMapping_jcls()
   RETURN Self

METHOD jifaces() CLASS PaymentGatewayMapping
   RETURN " TableMappingInterface " + ::JObject:jifaces()

    
METHOD jinit_PaymentGatewayMapping_1(l_paymentGatewayInterface) CLASS PaymentGatewayMapping
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentGatewayMapping()
        Self:f_paymentGatewayInterface := l_paymentGatewayInterface
   RETURN Self

    
METHOD toHashMap_0() CLASS PaymentGatewayMapping
        RETURN Self:f_paymentGatewayInterface:toHashMap_1( .F. )

    
METHOD toVector_0() CLASS PaymentGatewayMapping
        RETURN Self:f_paymentGatewayInterface:toVector_1( .F. )

    
METHOD getKey_0() CLASS PaymentGatewayMapping
        RETURN Self:f_paymentGatewayInterface:getKey_0()



