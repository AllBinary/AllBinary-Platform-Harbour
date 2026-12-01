// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.transaction
#include "hbclass.ch"

CREATE CLASS PaymentTransactionInterfaceFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_PaymentTransactionInt_4e538b571a METHOD jm1()
   MESSAGE jinit_PaymentTransactionInterfaceFactory_0 METHOD jm2()
   METHOD getInstance_1(l_orderReview)
ENDCLASS

CREATE CLASS PaymentTransactionInterfaceFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PaymentTransactionInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionInterfaceFactory_jstatics
    ::f_instance := PaymentTransactionInterfaceFactory():jinit_PaymentTransactionInterfaceFactory_0()
   RETURN Self

METHOD jm1() CLASS PaymentTransactionInterfaceFactory
   PaymentTransactionInterfaceFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS PaymentTransactionInterfaceFactory_jstatics
        RETURN PaymentTransactionInterfaceFactory_jcls():f_instance

    
METHOD jm2() CLASS PaymentTransactionInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentTransactionInt_4e538b571a()
   RETURN Self

    
METHOD getInstance_1(l_orderReview) CLASS PaymentTransactionInterfaceFactory
   LOCAL l_gatewayName, l_paymentType, l_paymentTransactionInterfaceFac_fc8cd43d78, l_paymentTransactionInterface, jvrv, jvx := "", jvcN70630, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gatewayName := l_orderReview:getPaymentMethod_0()
            IF ( l_gatewayName != NIL )
                l_paymentType := PaymentTypeUtil_jcls():getInstance_0():get_1( l_gatewayName )
                l_paymentTransactionInterfaceFac_fc8cd43d78 := l_paymentType:getPaymentTransactionInterfaceFa_c6ba7d0270()
                l_paymentTransactionInterface := l_paymentTransactionInterfaceFac_fc8cd43d78:getInstance_1( l_orderReview )
                jvrv := l_paymentTransactionInterface
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( ( ( e"Failed to create PaymentTransactionInterface: " + e"GatewayName is: " ) + l_gatewayName ) ) ) )
        RECOVER USING jvcN70630
            IF ValType( jvcN70630 ) != "C"
                jvcN70630 := JR_Caught( jvcN70630 )
                IF JR_InstanceOf( jvcN70630, "Exception" )
                l_e := jvcN70630
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENTERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( e"Failed to generate test data", Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70630 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



