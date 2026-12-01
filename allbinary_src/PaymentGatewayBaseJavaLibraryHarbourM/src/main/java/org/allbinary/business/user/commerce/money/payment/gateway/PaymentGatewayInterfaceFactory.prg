// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayInterfaceFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_PaymentGatewayInterfaceFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_PaymentGatewayInterfaceFactory_0 METHOD jm2()
   METHOD getInstance_1_HttpServletRequest(l_httpServletRequest)
   METHOD getInstance_1_BasicPaymentType(l_paymentType)
   METHOD getInstance_1_HashMap(l_hashMap)
   METHOD getInstance_1(a1)
ENDCLASS

CREATE CLASS PaymentGatewayInterfaceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentGatewayInterfaceFactory
   PaymentGatewayInterfaceFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS PaymentGatewayInterfaceFactory
   RETURN " PaymentGatewayInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS PaymentGatewayInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentGatewayInterfaceFactory()
   RETURN Self

    
METHOD getInstance_1_HttpServletRequest(l_httpServletRequest) CLASS PaymentGatewayInterfaceFactory
   LOCAL l_commonStrings, jvrv, jvx := "", jvcN70580, l_e
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENT )
                Self:f_logUtil:putF_3( e"Getting", Self, l_commonStrings:f_GET_INSTANCE )
            ENDIF
            jvrv := ::getInstance_1( RequestParams():jinit_RequestParams_1( l_httpServletRequest ):toHashMap_0() )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70580
            IF ValType( jvcN70580 ) != "C"
                jvcN70580 := JR_Caught( jvcN70580 )
                IF JR_InstanceOf( jvcN70580, "Exception" )
                l_e := jvcN70580
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENTERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"getInstance(HttpServletRequest)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70580 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_1_BasicPaymentType(l_paymentType) CLASS PaymentGatewayInterfaceFactory
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( PaymentGatewayData_jcls():f_NAME:toString_0(), l_paymentType:getName_0() )
        RETURN ::getInstance_1( l_hashMap )

    
METHOD getInstance_1_HashMap(l_hashMap) CLASS PaymentGatewayInterfaceFactory
   LOCAL l_commonStrings, l_gatewayName, l_paymentType, l_paymentGatewayInterfaceFactoryInterface, jvrv, jvx := "", jvcN71227, l_e
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_gatewayName := l_hashMap:get_1( PaymentGatewayData_jcls():f_NAME:toString_0() )
            l_paymentType := BasicPaymentTypeUtil_jcls():getInstance_0():get_1( l_gatewayName )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENT )
                Self:f_logUtil:putF_3( ( ( ( e"Getting PaymentGatewayInterface for PaymentType: " + l_paymentType:getName_0() ) + e" with: " ) + JR_Str( l_hashMap ) ), Self, l_commonStrings:f_GET_INSTANCE )
            ENDIF
            l_paymentGatewayInterfaceFactoryInterface := l_paymentType:getPaymentGatewayInterfaceFactoryInterface_0()
            jvrv := l_paymentGatewayInterfaceFactoryInterface:getInstance_1( l_hashMap )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71227
            IF ValType( jvcN71227 ) != "C"
                jvcN71227 := JR_Caught( jvcN71227 )
                IF JR_InstanceOf( jvcN71227, "Exception" )
                l_e := jvcN71227
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENTERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71227 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD getInstance_1(a1) CLASS PaymentGatewayInterfaceFactory
    IF JR_IsA(a1, "HttpServletRequest")
        RETURN ::getInstance_1_HttpServletRequest(a1)
    ENDIF
    IF JR_IsA(a1, "BasicPaymentType")
        RETURN ::getInstance_1_BasicPaymentType(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::getInstance_1_HashMap(a1)
    ENDIF
    RETURN ::getInstance_1_HttpServletRequest(a1)


