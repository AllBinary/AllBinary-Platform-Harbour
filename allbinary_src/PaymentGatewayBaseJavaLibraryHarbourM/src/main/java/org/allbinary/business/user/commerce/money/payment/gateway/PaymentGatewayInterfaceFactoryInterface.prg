// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayInterfaceFactoryInterface INHERIT JObject
   MESSAGE jinit_PaymentGatewayInterfaceFac_be361eb7f1 METHOD jm1()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS PaymentGatewayInterfaceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayInterfaceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayInterfaceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayInterfaceFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentGatewayInterfaceFactoryInterface
   RETURN Self

    
METHOD getInstance_1(l_hashMap) CLASS PaymentGatewayInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



