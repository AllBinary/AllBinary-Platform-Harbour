// Generated Code Do Not Modify
// package views.generic.address.billing
#include "hbclass.ch"

CREATE CLASS BillingAddressesView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_request
   VAR f_streetAddresses
   METHOD initFields_BillingAddressesView()
   METHOD jifaces()
   METHOD jinit_BillingAddressesView_1(l_transformInfoInterface)
   METHOD getRequest_0()
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS BillingAddressesView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BillingAddressesView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BillingAddressesView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BillingAddressesView_jstatics
   RETURN Self

METHOD initFields_BillingAddressesView() CLASS BillingAddressesView
   BillingAddressesView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BillingAddressesView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_BillingAddressesView_1(l_transformInfoInterface) CLASS BillingAddressesView
   LOCAL l_httpTransformInfoInterface
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_BillingAddressesView()
        l_httpTransformInfoInterface := ::getTransformInfoInterface_0()
        Self:f_request := l_httpTransformInfoInterface:getPageContext_0():getRequest_0()
   RETURN Self

    
METHOD getRequest_0() CLASS BillingAddressesView
        RETURN Self:f_request

    
METHOD toXmlNode_1(l_document) CLASS BillingAddressesView
   LOCAL l_billingAddressesNode, l_size, l_index, jvforN71378, l_streetAddress, jvrv, jvx := "", jvcN71266, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_billingAddressesNode := l_document:createElement_1( BillingAddressData_jcls():f_MULTIPLE )
            l_size := Self:f_streetAddresses:size_0()
            l_index := 0
            jvforN71378 := .T.
            DO WHILE IIF( jvforN71378, ( jvforN71378 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_streetAddress := Self:f_streetAddresses:get_1( l_index )
                l_billingAddressesNode:appendChild_1( l_streetAddress:toXmlNode_1( l_document ) )
            ENDDO
            l_billingAddressesNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, StreetAddressData_jcls():f_NUMBEROFADDRESSES, ::f_streetAddresses:size_0():toString_0() ) )
            jvrv := l_billingAddressesNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71266
            IF ValType( jvcN71266 ) != "C"
                jvcN71266 := JR_Caught( jvcN71266 )
                IF JR_InstanceOf( jvcN71266, "Exception" )
                l_e := jvcN71266
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71266 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS BillingAddressesView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS BillingAddressesView
   LOCAL jvrv, jvx := "", jvcN71965, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71965
            IF ValType( jvcN71965 ) != "C"
                jvcN71965 := JR_Caught( jvcN71965 )
                IF JR_InstanceOf( jvcN71965, "Exception" )
                l_e := jvcN71965
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71965 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



