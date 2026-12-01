// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.money.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayEntityInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_PaymentGatewayEntityInterface_0 METHOD jm1()
   METHOD getPaymentGatewayInterface_2(l_storeName, l_paymentType)
   METHOD findPaymentTypeVectorByStore_1(l_storeName)
   METHOD remove_2(l_storeName, l_paymentType)
   METHOD add_1(l_paymentGatewayInterface)
   METHOD update_1(l_paymentGatewayInterface)
ENDCLASS

CREATE CLASS PaymentGatewayEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS PaymentGatewayEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS PaymentGatewayEntityInterface
   RETURN Self

    
METHOD getPaymentGatewayInterface_2(l_storeName, l_paymentType) CLASS PaymentGatewayEntityInterface
   Break( JR_AbstractMethod( "getPaymentGatewayInterface" ) )
   RETURN NIL

    
METHOD findPaymentTypeVectorByStore_1(l_storeName) CLASS PaymentGatewayEntityInterface
   Break( JR_AbstractMethod( "findPaymentTypeVectorByStore" ) )
   RETURN NIL

    
METHOD remove_2(l_storeName, l_paymentType) CLASS PaymentGatewayEntityInterface
   Break( JR_AbstractMethod( "remove" ) )
   RETURN NIL

    
METHOD add_1(l_paymentGatewayInterface) CLASS PaymentGatewayEntityInterface
   Break( JR_AbstractMethod( "add" ) )
   RETURN NIL

    
METHOD update_1(l_paymentGatewayInterface) CLASS PaymentGatewayEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



