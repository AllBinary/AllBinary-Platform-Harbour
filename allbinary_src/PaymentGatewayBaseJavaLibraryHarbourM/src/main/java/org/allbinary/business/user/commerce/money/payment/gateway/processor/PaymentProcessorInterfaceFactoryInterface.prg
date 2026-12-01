// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.processor
#include "hbclass.ch"

CREATE CLASS PaymentProcessorInterfaceFactoryInterface INHERIT JObject
   MESSAGE jinit_PaymentProcessorInterfaceF_885d4201e3 METHOD jm1()
   METHOD getInstance_2(l_transformInfoInterface, l_paymentTransactionInterface)
ENDCLASS

CREATE CLASS PaymentProcessorInterfaceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentProcessorInterfaceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentProcessorInterfaceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentProcessorInterfaceFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentProcessorInterfaceFactoryInterface
   RETURN Self

    
METHOD getInstance_2(l_transformInfoInterface, l_paymentTransactionInterface) CLASS PaymentProcessorInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



