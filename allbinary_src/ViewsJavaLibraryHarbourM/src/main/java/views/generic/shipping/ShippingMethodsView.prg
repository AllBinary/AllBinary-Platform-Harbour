// Generated Code Do Not Modify
// package views.generic.shipping
#include "hbclass.ch"

CREATE CLASS ShippingMethodsView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_shippingMethods
   VAR f_storeFrontInterface
   METHOD initFields_ShippingMethodsView()
   METHOD jifaces()
   METHOD jinit_ShippingMethodsView_1(l_transformInfoInterface)
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS ShippingMethodsView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingMethodsView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingMethodsView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingMethodsView_jstatics
   RETURN Self

METHOD initFields_ShippingMethodsView() CLASS ShippingMethodsView
   ShippingMethodsView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ShippingMethodsView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_ShippingMethodsView_1(l_transformInfoInterface) CLASS ShippingMethodsView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_ShippingMethodsView()
        Self:f_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( ::getTransformInfoInterface_0():getStoreName_0() )
        Self:f_shippingMethods := ShippingMethods():jinit_ShippingMethods_2( Self:f_abeClientInformation, Self:f_storeFrontInterface )
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS ShippingMethodsView
   LOCAL l_shippingMethodsNode, l_order, l_basket, l_shippingAddressesEntityInterface, l_streetAddress, l_shippingVector, l_size, l_index, jvforN73755, l_shippingMethodNode, l_shipping, l_shippingView, l_shippingCost, l_subTotal, l_taxRate, l_tax, l_total, jvrv, jvx := "", jvcN73377, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_shippingMethodsNode := l_document:createElement_1( ShippingMethodsData_jcls():f_SHIPPINGMETHODSORDERSUMMARIES )
            l_order := ::getWeblisketSession_0():getOrder_0()
            l_basket := ::getWeblisketSession_0():getOrder_0():getBasket_0()
            l_shippingAddressesEntityInterface := ShippingAddressesEntityFactory_jcls():getInstance_0():getInstance_1( ::getWeblisketSession_0():getUserName_0() )
            l_streetAddress := l_shippingAddressesEntityInterface:getDefault_0()
            l_shippingVector := Self:f_shippingMethods:get_0()
            l_size := l_shippingVector:size_0()
            l_index := 0
            jvforN73755 := .T.
            DO WHILE IIF( jvforN73755, ( jvforN73755 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_shippingMethodNode := l_document:createElement_1( ShippingMethodsData_jcls():f_SHIPPINGMETHODORDERSUMMARY )
                l_shipping := l_shippingVector:get_1( l_index )
                l_shippingView := l_shipping
                l_shippingMethodNode:appendChild_1( l_shippingView:toXmlNode_1( l_document ) )
                l_shippingCost := l_shipping:getCost_1( l_order )
                l_subTotal := l_basket:getSubTotal_0()
                l_taxRate := TaxFactory_jcls():getInstance_0():getInstance_2( Self:f_abeClientInformation, ::f_storeFrontInterface ):getTaxRate_2( l_streetAddress, ::f_storeFrontInterface )
                l_tax := Money():jinit_Money_0()
                l_total := Money():jinit_Money_0()
                l_total:add_1( l_shippingCost:toString_0() )
                l_total:add_1( l_subTotal:toString_0() )
                l_tax:add_1( l_total:toString_0() )
                l_tax:multiply_1( l_taxRate )
                l_total:add_1( l_tax:toString_0() )
                l_shippingMethodNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, ShippingMethodsData_jcls():f_SHIPPINGCOST, l_shippingCost:toString_0() ) )
                l_shippingMethodNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, ShippingMethodsData_jcls():f_TAXRATE, l_taxRate:toString_0() ) )
                l_shippingMethodNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, ShippingMethodsData_jcls():f_SUBTOTAL, l_subTotal:toString_0() ) )
                l_shippingMethodNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, ShippingMethodsData_jcls():f_TAX, l_tax:toString_0() ) )
                l_shippingMethodNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, ShippingMethodsData_jcls():f_TOTAL, l_total:toString_0() ) )
                l_shippingMethodNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, EntryData_jcls():getInstance_0():f_DEFAULT, Self:f_shippingMethods:getDefault_0():getName_0() ) )
                l_shippingMethodsNode:appendChild_1( l_shippingMethodNode )
            ENDDO
            jvrv := l_shippingMethodsNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73377
            IF ValType( jvcN73377 ) != "C"
                jvcN73377 := JR_Caught( jvcN73377 )
                IF JR_InstanceOf( jvcN73377, "Exception" )
                l_e := jvcN73377
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN73377 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS ShippingMethodsView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS ShippingMethodsView
   LOCAL jvrv, jvx := "", jvcN75359, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75359
            IF ValType( jvcN75359 ) != "C"
                jvcN75359 := JR_Caught( jvcN75359 )
                IF JR_InstanceOf( jvcN75359, "Exception" )
                l_e := jvcN75359
            l_error := e"Failed to view ShippingMethods"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75359 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



