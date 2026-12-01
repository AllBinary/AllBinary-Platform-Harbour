// Generated Code Do Not Modify
// package views.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS ShippingAddressView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_request
   VAR f_streetAddress
   METHOD initFields_ShippingAddressView()
   METHOD jifaces()
   METHOD jinit_ShippingAddressView_1(l_transformInfoInterface)
   METHOD getRequest_0()
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS ShippingAddressView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingAddressView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingAddressView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingAddressView_jstatics
   RETURN Self

METHOD initFields_ShippingAddressView() CLASS ShippingAddressView
   ShippingAddressView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ShippingAddressView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_ShippingAddressView_1(l_transformInfoInterface) CLASS ShippingAddressView
   LOCAL l_httpTransformInfoInterface
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_ShippingAddressView()
        l_httpTransformInfoInterface := ::getTransformInfoInterface_0()
        Self:f_request := l_httpTransformInfoInterface:getPageContext_0():getRequest_0()
   RETURN Self

    
METHOD getRequest_0() CLASS ShippingAddressView
        RETURN Self:f_request

    
METHOD toXmlNode_1(l_document) CLASS ShippingAddressView
   LOCAL l_formNode, jvrv, jvx := "", jvcN70748, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_formNode := l_document:createElement_1( StreetAddressData_jcls():f_FORM )
            l_formNode:appendChild_1( Self:f_streetAddress:toXmlNode_1( l_document ) )
            jvrv := l_formNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70748
            IF ValType( jvcN70748 ) != "C"
                jvcN70748 := JR_Caught( jvcN70748 )
                IF JR_InstanceOf( jvcN70748, "Exception" )
                l_e := jvcN70748
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70748 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS ShippingAddressView
        ::addDomNodeInterface_1( Self )
        ::addDomNodeInterface_1( StatesView():jinit_StatesView_0() )
    RETURN NIL

    
METHOD view_0() CLASS ShippingAddressView
   LOCAL jvrv, jvx := "", jvcN71214, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71214
            IF ValType( jvcN71214 ) != "C"
                jvcN71214 := JR_Caught( jvcN71214 )
                IF JR_InstanceOf( jvcN71214, "Exception" )
                l_e := jvcN71214
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71214 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



