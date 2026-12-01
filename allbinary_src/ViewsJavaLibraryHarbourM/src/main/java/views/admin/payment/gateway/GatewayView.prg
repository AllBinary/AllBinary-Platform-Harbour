// Generated Code Do Not Modify
// package views.admin.payment.gateway
#include "hbclass.ch"

CREATE CLASS GatewayView INHERIT PaymentGatewayViewAbstract
   VAR f_logUtil
   METHOD initFields_GatewayView()
   METHOD jinit_GatewayView_1(l_transformInfoInterface)
   METHOD getFormData_1(l_request)
   METHOD view_0()
ENDCLASS

CREATE CLASS GatewayView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GatewayView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GatewayView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GatewayView_jstatics
   RETURN Self

METHOD initFields_GatewayView() CLASS GatewayView
   GatewayView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GatewayView_1(l_transformInfoInterface) CLASS GatewayView
        ::PaymentGatewayViewAbstract:jinit_PaymentGatewayViewAbstract_1( l_transformInfoInterface )
        ::initFields_GatewayView()
   RETURN Self

    
METHOD getFormData_1(l_request) CLASS GatewayView
        ::PaymentGatewayViewAbstract:getFormData_1( l_request )
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( ::getPaymentGatewayPrimaryKey_0():getName_0() )
            ::getPaymentGatewayPrimaryKey_0():setName_1( ::getWeblisketSession_0():getPaymentMethod_0() )
        ENDIF
    RETURN NIL

    
METHOD view_0() CLASS GatewayView
   LOCAL l_paymentGatewayInterface, jvrv, jvx := "", jvcN71468, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentGatewayInterface := PaymentGatewayEntityFactory_jcls():getInstance_0():getPaymentGatewayInterface_2( ::getPaymentGatewayPrimaryKey_0():getStoreName_0(), BasicPaymentTypeUtil_jcls():getInstance_0():get_1( ::getPaymentGatewayPrimaryKey_0():getName_0() ) )
            jvrv := PaymentGatewayComponent():jinit_PaymentGatewayComponent_2( ::getTransformInfoInterface_0(), l_paymentGatewayInterface ):view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71468
            IF ValType( jvcN71468 ) != "C"
                jvcN71468 := JR_Caught( jvcN71468 )
                IF JR_InstanceOf( jvcN71468, "Exception" )
                l_e := jvcN71468
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"edit()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71468 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



