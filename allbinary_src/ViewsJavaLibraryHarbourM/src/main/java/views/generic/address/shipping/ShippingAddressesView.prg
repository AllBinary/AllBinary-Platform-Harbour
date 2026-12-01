// Generated Code Do Not Modify
// package views.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS ShippingAddressesView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_request
   VAR f_streetAddressList
   METHOD initFields_ShippingAddressesView()
   METHOD jifaces()
   METHOD jinit_ShippingAddressesView_1(l_transformInfoInterface)
   METHOD getRequest_0()
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS ShippingAddressesView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingAddressesView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingAddressesView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingAddressesView_jstatics
   RETURN Self

METHOD initFields_ShippingAddressesView() CLASS ShippingAddressesView
   ShippingAddressesView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ShippingAddressesView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_ShippingAddressesView_1(l_transformInfoInterface) CLASS ShippingAddressesView
   LOCAL l_httpTransformInfoInterface
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_ShippingAddressesView()
        l_httpTransformInfoInterface := ::getTransformInfoInterface_0()
        Self:f_request := l_httpTransformInfoInterface:getPageContext_0():getRequest_0()
   RETURN Self

    
METHOD getRequest_0() CLASS ShippingAddressesView
        RETURN Self:f_request

    
METHOD toXmlNode_1(l_document) CLASS ShippingAddressesView
   LOCAL l_billingAddressesNode, l_size, l_index, jvforN71368, l_streetAddress, jvrv, jvx := "", jvcN71256, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_billingAddressesNode := l_document:createElement_1( ShippingAddressData_jcls():f_MULTIPLE )
            l_size := Self:f_streetAddressList:size_0()
            l_index := 0
            jvforN71368 := .T.
            DO WHILE IIF( jvforN71368, ( jvforN71368 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_streetAddress := Self:f_streetAddressList:get_1( l_index )
                l_billingAddressesNode:appendChild_1( l_streetAddress:toXmlNode_1( l_document ) )
            ENDDO
            l_billingAddressesNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, StreetAddressData_jcls():f_NUMBEROFADDRESSES, ::f_streetAddressList:size_0():toString_0() ) )
            jvrv := l_billingAddressesNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71256
            IF ValType( jvcN71256 ) != "C"
                jvcN71256 := JR_Caught( jvcN71256 )
                IF JR_InstanceOf( jvcN71256, "Exception" )
                l_e := jvcN71256
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71256 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS ShippingAddressesView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS ShippingAddressesView
   LOCAL jvrv, jvx := "", jvcN71967, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71967
            IF ValType( jvcN71967 ) != "C"
                jvcN71967 := JR_Caught( jvcN71967 )
                IF JR_InstanceOf( jvcN71967, "Exception" )
                l_e := jvcN71967
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71967 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



