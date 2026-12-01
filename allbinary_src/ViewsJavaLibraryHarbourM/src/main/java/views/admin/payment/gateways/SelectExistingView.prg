// Generated Code Do Not Modify
// package views.admin.payment.gateways
#include "hbclass.ch"

CREATE CLASS SelectExistingView INHERIT PaymentGatewayViewAbstract
   VAR f_logUtil
   METHOD initFields_SelectExistingView()
   METHOD jinit_SelectExistingView_1(l_transformInfoInterface)
   METHOD view_0()
ENDCLASS

CREATE CLASS SelectExistingView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectExistingView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectExistingView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectExistingView_jstatics
   RETURN Self

METHOD initFields_SelectExistingView() CLASS SelectExistingView
   SelectExistingView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_SelectExistingView_1(l_transformInfoInterface) CLASS SelectExistingView
        ::PaymentGatewayViewAbstract:jinit_PaymentGatewayViewAbstract_1( l_transformInfoInterface )
        ::initFields_SelectExistingView()
   RETURN Self

    
METHOD view_0() CLASS SelectExistingView
   LOCAL l_paymentGatewayEntityInterface, l_existingGateways, jvrv, jvx := "", jvcN70987, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentGatewayEntityInterface := PaymentGatewayEntityFactory_jcls():getInstance_0()
            l_existingGateways := l_paymentGatewayEntityInterface:findPaymentTypeVectorByStore_1( ::getPaymentGatewayPrimaryKey_0():getStoreName_0() )
            jvrv := PaymentGatewaysView():jinit_PaymentGatewaysView_2( ::getTransformInfoInterface_0(), l_existingGateways ):view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70987
            IF ValType( jvcN70987 ) != "C"
                jvcN70987 := JR_Caught( jvcN70987 )
                IF JR_InstanceOf( jvcN70987, "Exception" )
                l_e := jvcN70987
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70987 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



