// Generated Code Do Not Modify
// package views.admin.payment.gateways
#include "hbclass.ch"

CREATE CLASS SelectNewView INHERIT PaymentGatewayViewAbstract
   VAR f_logUtil
   METHOD initFields_SelectNewView()
   METHOD jinit_SelectNewView_1(l_transformInfoInterface)
   METHOD view_0()
ENDCLASS

CREATE CLASS SelectNewView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectNewView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectNewView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectNewView_jstatics
   RETURN Self

METHOD initFields_SelectNewView() CLASS SelectNewView
   SelectNewView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_SelectNewView_1(l_transformInfoInterface) CLASS SelectNewView
        ::PaymentGatewayViewAbstract:jinit_PaymentGatewayViewAbstract_1( l_transformInfoInterface )
        ::initFields_SelectNewView()
   RETURN Self

    
METHOD view_0() CLASS SelectNewView
   LOCAL l_paymentGatewayEntityInterface, l_existingGateways, l_allGatewaysLessExisting, jvrv, jvx := "", jvcN71187, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentGatewayEntityInterface := PaymentGatewayEntityFactory_jcls():getInstance_0()
            l_existingGateways := l_paymentGatewayEntityInterface:findPaymentTypeVectorByStore_1( ::getPaymentGatewayPrimaryKey_0():getStoreName_0() )
            l_allGatewaysLessExisting := BasicPaymentTypeUtil_jcls():getInstance_0():difference_1( l_existingGateways )
            jvrv := PaymentGatewaysView():jinit_PaymentGatewaysView_2( ::getTransformInfoInterface_0(), l_allGatewaysLessExisting ):view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71187
            IF ValType( jvcN71187 ) != "C"
                jvcN71187 := JR_Caught( jvcN71187 )
                IF JR_InstanceOf( jvcN71187, "Exception" )
                l_e := jvcN71187
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71187 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



