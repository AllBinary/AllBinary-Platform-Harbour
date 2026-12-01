// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayDomNodeFactoryInterface INHERIT JObject
   MESSAGE jinit_PaymentGatewayDomNodeFacto_ab1d5cb25c METHOD jm1()
   METHOD getInstance_1(l_paymentGatewayInterface)
ENDCLASS

CREATE CLASS PaymentGatewayDomNodeFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayDomNodeFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayDomNodeFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayDomNodeFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentGatewayDomNodeFactoryInterface
   RETURN Self

    
METHOD getInstance_1(l_paymentGatewayInterface) CLASS PaymentGatewayDomNodeFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



