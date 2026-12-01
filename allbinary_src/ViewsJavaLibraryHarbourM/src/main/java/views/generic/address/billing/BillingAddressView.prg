// Generated Code Do Not Modify
// package views.generic.address.billing
#include "hbclass.ch"

CREATE CLASS BillingAddressView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_request
   VAR f_streetAddress
   METHOD initFields_BillingAddressView()
   METHOD jifaces()
   METHOD jinit_BillingAddressView_1(l_transformInfoInterface)
   METHOD getRequest_0()
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS BillingAddressView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BillingAddressView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BillingAddressView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BillingAddressView_jstatics
   RETURN Self

METHOD initFields_BillingAddressView() CLASS BillingAddressView
   BillingAddressView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BillingAddressView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_BillingAddressView_1(l_transformInfoInterface) CLASS BillingAddressView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_BillingAddressView()
        Self:f_request := ::getPageContext_0():getRequest_0()
   RETURN Self

    
METHOD getRequest_0() CLASS BillingAddressView
        RETURN Self:f_request

    
METHOD toXmlNode_1(l_document) CLASS BillingAddressView
   LOCAL l_formNode, jvrv, jvx := "", jvcN70653, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_formNode := l_document:createElement_1( StreetAddressData_jcls():f_FORM )
            l_formNode:appendChild_1( Self:f_streetAddress:toXmlNode_1( l_document ) )
            jvrv := l_formNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70653
            IF ValType( jvcN70653 ) != "C"
                jvcN70653 := JR_Caught( jvcN70653 )
                IF JR_InstanceOf( jvcN70653, "Exception" )
                l_e := jvcN70653
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70653 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS BillingAddressView
        ::addDomNodeInterface_1( Self )
        ::addDomNodeInterface_1( StatesView():jinit_StatesView_0() )
    RETURN NIL

    
METHOD view_0() CLASS BillingAddressView
   LOCAL jvrv, jvx := "", jvcN71119, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71119
            IF ValType( jvcN71119 ) != "C"
                jvcN71119 := JR_Caught( jvcN71119 )
                IF JR_InstanceOf( jvcN71119, "Exception" )
                l_e := jvcN71119
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71119 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



