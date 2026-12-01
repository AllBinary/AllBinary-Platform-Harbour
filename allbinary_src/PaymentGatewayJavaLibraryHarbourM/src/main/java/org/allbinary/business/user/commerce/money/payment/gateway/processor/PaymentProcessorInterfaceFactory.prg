// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.processor
#include "hbclass.ch"

CREATE CLASS PaymentProcessorInterfaceFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_PaymentProcessorInterfaceFactory METHOD jm1()
   MESSAGE jinit_PaymentProcessorInterfaceFactory_0 METHOD jm2()
   METHOD getInstance_1(l_transformInfoInterface)
ENDCLASS

CREATE CLASS PaymentProcessorInterfaceFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PaymentProcessorInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentProcessorInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentProcessorInterfaceFactory_jstatics
    ::f_instance := PaymentProcessorInterfaceFactory():jinit_PaymentProcessorInterfaceFactory_0()
   RETURN Self

METHOD jm1() CLASS PaymentProcessorInterfaceFactory
   PaymentProcessorInterfaceFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS PaymentProcessorInterfaceFactory_jstatics
        RETURN PaymentProcessorInterfaceFactory_jcls():f_instance

    
METHOD jm2() CLASS PaymentProcessorInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentProcessorInterfaceFactory()
   RETURN Self

    
METHOD getInstance_1(l_transformInfoInterface) CLASS PaymentProcessorInterfaceFactory
   LOCAL l_paymentTransactionInterface, l_gatewayName, l_paymentType, l_paymentProcessorInterfaceFactoryInterface, jvrv, jvx := "", jvcN70682, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentTransactionInterface := PaymentTransactionInterfaceRequestFactory_jcls():getInstance_0():getInstance_1( l_transformInfoInterface )
            l_gatewayName := l_paymentTransactionInterface:getOrderHistory_0():getPaymentMethod_0()
            IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_gatewayName ) )
                l_paymentType := PaymentTypeUtil_jcls():getInstance_0():get_1( l_gatewayName )
                l_paymentProcessorInterfaceFactoryInterface := l_paymentType:getPaymentProcessorInterfaceFact_04f3bc097c()
                jvrv := l_paymentProcessorInterfaceFactoryInterface:getInstance_2( l_transformInfoInterface, l_paymentTransactionInterface )
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Error Getting PaymentProcessorInterface" ) ) )
        RECOVER USING jvcN70682
            IF ValType( jvcN70682 ) != "C"
                jvcN70682 := JR_Caught( jvcN70682 )
                IF JR_InstanceOf( jvcN70682, "Exception" )
                l_e := jvcN70682
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENTERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70682 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



