// Generated Code Do Not Modify
// package views.admin.payment
#include "hbclass.ch"

CREATE CLASS PaymentProcessorComponent INHERIT HttpStoreComponentView
   VAR f_logUtil
   METHOD initFields_PaymentProcessorComponent()
   METHOD jinit_PaymentProcessorComponent_1(l_transformInfoInterface)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS PaymentProcessorComponent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentProcessorComponent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentProcessorComponent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentProcessorComponent_jstatics
   RETURN Self

METHOD initFields_PaymentProcessorComponent() CLASS PaymentProcessorComponent
   PaymentProcessorComponent_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PaymentProcessorComponent_1(l_transformInfoInterface) CLASS PaymentProcessorComponent
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_PaymentProcessorComponent()
   RETURN Self

    
METHOD addDomNodeInterfaces_0() CLASS PaymentProcessorComponent
   LOCAL l_paymentProcessorInterface, l_httpTransformInfoInterface
        l_paymentProcessorInterface := PaymentProcessorInterfaceFactory_jcls():getInstance_0():getInstance_1( ::getTransformInfoInterface_0() )
        l_paymentProcessorInterface:process_0()
        l_httpTransformInfoInterface := ::getTransformInfoInterface_0()
        l_httpTransformInfoInterface:getWeblisketSession_0():removeBasket_0()
        ::addDomNodeInterface_1( l_paymentProcessorInterface )
    RETURN NIL

    
METHOD view_0() CLASS PaymentProcessorComponent
   LOCAL jvrv, jvx := "", jvcN69980, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69980
            IF ValType( jvcN69980 ) != "C"
                jvcN69980 := JR_Caught( jvcN69980 )
                IF JR_InstanceOf( jvcN69980, "Exception" )
                l_e := jvcN69980
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69980 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



