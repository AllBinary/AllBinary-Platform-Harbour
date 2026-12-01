// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayView INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_paymentGatewayInterface
   METHOD initFields_PaymentGatewayView()
   METHOD jifaces()
   METHOD jinit_PaymentGatewayView_1(l_paymentGatewayInterface)
   METHOD getPaymentGatewayInterface_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS PaymentGatewayView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayView_jstatics
   RETURN Self

METHOD initFields_PaymentGatewayView() CLASS PaymentGatewayView
   PaymentGatewayView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS PaymentGatewayView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_PaymentGatewayView_1(l_paymentGatewayInterface) CLASS PaymentGatewayView
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentGatewayView()
        Self:f_paymentGatewayInterface := l_paymentGatewayInterface
   RETURN Self

    
METHOD getPaymentGatewayInterface_0() CLASS PaymentGatewayView
        RETURN Self:f_paymentGatewayInterface

    
METHOD toHashMap_0() CLASS PaymentGatewayView
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS PaymentGatewayView
   LOCAL l_hashMap, l_paymentGatewayNode, jvrv, jvx := "", jvcN70871, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"toXmlNode" )
            ENDIF
            l_hashMap := PaymentGatewayMapping():jinit_PaymentGatewayMapping_1( Self:f_paymentGatewayInterface ):toHashMap_0()
            l_hashMap:putAll_1( ::toHashMap_0() )
            l_paymentGatewayNode := ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, PaymentGatewayData_jcls():f_NAME:toString_0(), l_hashMap )
            jvrv := l_paymentGatewayNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70871
            IF ValType( jvcN70871 ) != "C"
                jvcN70871 := JR_Caught( jvcN70871 )
                IF JR_InstanceOf( jvcN70871, "Exception" )
                l_e := jvcN70871
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70871 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



