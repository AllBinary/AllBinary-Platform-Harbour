// Generated Code Do Not Modify
// package views.generic.basket
#include "hbclass.ch"

CREATE CLASS BasketView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_request
   METHOD initFields_BasketView()
   METHOD jifaces()
   METHOD jinit_BasketView_1(l_transformInfoInterface)
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS BasketView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasketView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasketView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasketView_jstatics
   RETURN Self

METHOD initFields_BasketView() CLASS BasketView
   BasketView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasketView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_BasketView_1(l_transformInfoInterface) CLASS BasketView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_BasketView()
        Self:f_request := ::getPageContext_0():getRequest_0()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS BasketView
   LOCAL l_inventoryEntity, l_basketInterface, l_basketNode, l_itemsAndNumberInBasket, l_numberOfResults, l_items, l_productArray, l_size, l_index, jvforN75324, l_product, l_itemInterface, l_basicItemView, l_node, l_numberInBasket, l_itemPrice, l_itemTotal, l_totalNumberNode, l_totalNumberTextNode, l_totalWeightNode, l_totalWeightTextNode, l_subTotalNode, l_subTotalTextNode, jvrv, jvx := "", jvcN74935, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_inventoryEntity := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0()
            l_basketInterface := ::getWeblisketSession_0():getOrder_0():getBasket_0()
            l_basketNode := l_document:createElement_1( BasketData_jcls():f_BASKET )
            l_itemsAndNumberInBasket := l_basketInterface:getItems_0()
            l_numberOfResults := 1
            l_items := l_itemsAndNumberInBasket:keySet_0()
            l_productArray := l_items:toArray_0()
            l_size := Len( l_productArray )
            l_index := 0
            jvforN75324 := .T.
            DO WHILE IIF( jvforN75324, ( jvforN75324 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_product := String_jcls():newString_1( l_productArray[ l_index + 1 ] )
                l_itemInterface := l_inventoryEntity:getItem_1( l_product )
                IF ( l_itemInterface != NIL )
                    l_basicItemView := BasicItemView():jinit_BasicItemView_2( l_itemInterface, BasicArrayListD():jinit_BasicArrayListD_0() )
                    l_node := l_basicItemView:toXmlNode_1( l_document )
                    l_numberInBasket := l_basketInterface:getNumberOf_1( l_product ):toString_0()
                    l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, BasketData_jcls():f_ITEMTOTALINBASKET, l_numberInBasket ) )
                    l_itemPrice := l_itemInterface:getPrice_0()
                    l_itemTotal := Money():jinit_Money_1( l_itemPrice )
                    l_itemTotal:multiply_1( l_basketInterface:getNumberOf_1( l_product ):intValue_0() )
                    l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, BasketData_jcls():f_ITEMTOTAL, l_itemTotal:toString_0() ) )
                    l_basketNode:appendChild_1( l_node )
                ELSE
                    Self:f_logUtil:putF_3( ( e"Product Failed: " + l_product ), Self, e"toXmlNode" )
                ENDIF
                l_numberOfResults++
            ENDDO
            l_totalNumberNode := l_document:createElement_1( SearchData_jcls():f_TOTAL_NUMBER_ITEMS )
            l_totalNumberTextNode := l_document:createTextNode_1( l_basketInterface:getNumberOfItems_0():toString_0() )
            l_totalNumberNode:appendChild_1( l_totalNumberTextNode )
            l_totalWeightNode := l_document:createElement_1( BasketData_jcls():f_TOTALWEIGHT )
            l_totalWeightTextNode := l_document:createTextNode_1( l_basketInterface:getTotalWeight_0():toString_0() )
            l_totalWeightNode:appendChild_1( l_totalWeightTextNode )
            l_subTotalNode := l_document:createElement_1( BasketData_jcls():f_SUBTOTAL )
            l_subTotalTextNode := l_document:createTextNode_1( l_basketInterface:getSubTotal_0():toString_0() )
            l_subTotalNode:appendChild_1( l_subTotalTextNode )
            l_basketNode:appendChild_1( l_totalNumberNode )
            l_basketNode:appendChild_1( l_totalWeightNode )
            l_basketNode:appendChild_1( l_subTotalNode )
            jvrv := l_basketNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74935
            IF ValType( jvcN74935 ) != "C"
                jvcN74935 := JR_Caught( jvcN74935 )
                IF JR_InstanceOf( jvcN74935, "Exception" )
                l_e := jvcN74935
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN74935 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS BasketView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS BasketView
   LOCAL jvrv, jvx := "", jvcN77030, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77030
            IF ValType( jvcN77030 ) != "C"
                jvcN77030 := JR_Caught( jvcN77030 )
                IF JR_InstanceOf( jvcN77030, "Exception" )
                l_e := jvcN77030
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN77030 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



