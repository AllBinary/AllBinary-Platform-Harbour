// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayEncryptedMapping INHERIT JObject
   VAR f_paymentGatewayInterface
   MESSAGE initFields_PaymentGatewayEncryptedMapping METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_PaymentGatewayEncryptedMapping_1 METHOD jm2(l_paymentGatewayInterface)
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD getKey_0()
ENDCLASS

CREATE CLASS PaymentGatewayEncryptedMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayEncryptedMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayEncryptedMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayEncryptedMapping_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentGatewayEncryptedMapping
   PaymentGatewayEncryptedMapping_jcls()
   RETURN Self

METHOD jifaces() CLASS PaymentGatewayEncryptedMapping
   RETURN " TableMappingInterface " + ::JObject:jifaces()

    
METHOD jm2(l_paymentGatewayInterface) CLASS PaymentGatewayEncryptedMapping
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentGatewayEncryptedMapping()
        Self:f_paymentGatewayInterface := l_paymentGatewayInterface
   RETURN Self

    
METHOD toHashMap_0() CLASS PaymentGatewayEncryptedMapping
        RETURN Self:f_paymentGatewayInterface:toHashMap_1( .T. )

    
METHOD toVector_0() CLASS PaymentGatewayEncryptedMapping
        RETURN Self:f_paymentGatewayInterface:toVector_1( .T. )

    
METHOD getKey_0() CLASS PaymentGatewayEncryptedMapping
        RETURN Self:f_paymentGatewayInterface:getKey_0()



