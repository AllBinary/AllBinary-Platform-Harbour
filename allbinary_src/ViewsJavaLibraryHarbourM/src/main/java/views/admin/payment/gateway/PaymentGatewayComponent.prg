// Generated Code Do Not Modify
// package views.admin.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayComponent INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_paymentGatewayInterface
   METHOD initFields_PaymentGatewayComponent()
   METHOD jinit_PaymentGatewayComponent_2(l_transformInfoInterface, l_paymentGatewayInterface)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS PaymentGatewayComponent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayComponent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayComponent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayComponent_jstatics
   RETURN Self

METHOD initFields_PaymentGatewayComponent() CLASS PaymentGatewayComponent
   PaymentGatewayComponent_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PaymentGatewayComponent_2(l_transformInfoInterface, l_paymentGatewayInterface) CLASS PaymentGatewayComponent
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_PaymentGatewayComponent()
        Self:f_paymentGatewayInterface := l_paymentGatewayInterface
   RETURN Self

    
METHOD addDomNodeInterfaces_0() CLASS PaymentGatewayComponent
   LOCAL l_paymentType, l_paymentGatewayDomNodeFactoryInterface, l_domNodeInterface
        l_paymentType := BasicPaymentTypeUtil_jcls():getInstance_0():get_1( Self:f_paymentGatewayInterface:getName_0() )
        l_paymentGatewayDomNodeFactoryInterface := l_paymentType:getPaymentGatewayDomNodeFactoryInterface_0()
        l_domNodeInterface := l_paymentGatewayDomNodeFactoryInterface:getInstance_1( Self:f_paymentGatewayInterface )
        ::addDomNodeInterface_1( l_domNodeInterface )
    RETURN NIL

    
METHOD view_0() CLASS PaymentGatewayComponent
   LOCAL jvrv, jvx := "", jvcN70679, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70679
            IF ValType( jvcN70679 ) != "C"
                jvcN70679 := JR_Caught( jvcN70679 )
                IF JR_InstanceOf( jvcN70679, "Exception" )
                l_e := jvcN70679
            l_error := e"Failed to view payment gateway"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70679 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



