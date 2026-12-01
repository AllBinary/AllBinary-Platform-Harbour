// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.transaction
#include "hbclass.ch"

CREATE CLASS PaymentTransactionInterfaceFactoryInterface INHERIT JObject
   MESSAGE jinit_PaymentTransactionInterfac_15da667d17 METHOD jm1()
   METHOD getInstance_1(l_orderHistory)
   MESSAGE getSaleTransaction_1 METHOD jm2(l_tenderType)
   MESSAGE getCreditTransaction_1 METHOD jm3(l_tenderType)
   MESSAGE getAuthorizationTransaction_1 METHOD jm4(l_tenderType)
   MESSAGE getCaptureDelayedTransaction_1 METHOD jm5(l_tenderType)
   MESSAGE getVoidTransaction_1 METHOD jm6(l_tenderType)
   MESSAGE getInquiryTransaction_1 METHOD jm7(l_tenderType)
ENDCLASS

CREATE CLASS PaymentTransactionInterfaceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentTransactionInterfaceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionInterfaceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionInterfaceFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentTransactionInterfaceFactoryInterface
   RETURN Self

    
METHOD getInstance_1(l_orderHistory) CLASS PaymentTransactionInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL

    
METHOD jm2(l_tenderType) CLASS PaymentTransactionInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getSaleTransaction" ) )
   RETURN NIL

    
METHOD jm3(l_tenderType) CLASS PaymentTransactionInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getCreditTransaction" ) )
   RETURN NIL

    
METHOD jm4(l_tenderType) CLASS PaymentTransactionInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getAuthorizationTransaction" ) )
   RETURN NIL

    
METHOD jm5(l_tenderType) CLASS PaymentTransactionInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getCaptureDelayedTransaction" ) )
   RETURN NIL

    
METHOD jm6(l_tenderType) CLASS PaymentTransactionInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getVoidTransaction" ) )
   RETURN NIL

    
METHOD jm7(l_tenderType) CLASS PaymentTransactionInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getInquiryTransaction" ) )
   RETURN NIL



