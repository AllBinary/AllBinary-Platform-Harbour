// Generated Code Do Not Modify
// package views.generic.order.history
#include "hbclass.ch"

CREATE CLASS OrderHistoryView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_request
   VAR f_shipped
   VAR f_partiallyShipped
   VAR f_processing
   VAR f_preprocessing
   VAR f_cancelled
   METHOD initFields_OrderHistoryView()
   METHOD jifaces()
   METHOD jinit_OrderHistoryView_1(l_transformInfoInterface)
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS OrderHistoryView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHistoryView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistoryView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistoryView_jstatics
   RETURN Self

METHOD initFields_OrderHistoryView() CLASS OrderHistoryView
   OrderHistoryView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS OrderHistoryView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_OrderHistoryView_1(l_transformInfoInterface) CLASS OrderHistoryView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_OrderHistoryView()
        Self:f_request := ::getPageContext_0():getRequest_0()
        Self:f_preprocessing := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_PREPROCESSINGNAME )
        Self:f_shipped := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_SHIPPEDNAME )
        Self:f_partiallyShipped := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_PARTIALLYSHIPPEDNAME )
        Self:f_processing := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_PROCESSINGNAME )
        Self:f_cancelled := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_CANCELLEDNAME )
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS OrderHistoryView
   LOCAL l_node, l_orderHistoryEntity, l_orderReviewVector, l_size, l_index, jvforN76427, l_orderHistory, l_orderHistoryNode, l_orderNode, jvrv, jvx := "", jvcN76182, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_node := l_document:createElement_1( OrderData_jcls():f_ORDERS )
            l_orderHistoryEntity := OrderHistoryEntity():jinit_OrderHistoryEntity_0()
            l_orderReviewVector := l_orderHistoryEntity:getOrders_1( ::getWeblisketSession_0():getUserName_0() )
            l_size := l_orderReviewVector:size_0()
            l_index := 0
            jvforN76427 := .T.
            DO WHILE IIF( jvforN76427, ( jvforN76427 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_orderHistory := l_orderReviewVector:get_1( l_index )
                l_orderHistoryNode := l_orderHistory:toXmlNode_1( l_document )
                l_orderNode := l_document:createElement_1( l_orderHistory:getPaymentMethod_0() )
                l_node:appendChild_1( l_orderHistory:toXmlNode_1( l_document ) )
            ENDDO
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"Attempt to View a users order history", Self, e"view" )
            ENDIF
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, OrderHistoryData_jcls():f_PREPROCESSINGNAME, OrderHistoryData_jcls():f_PREPROCESSING ) )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, OrderHistoryData_jcls():f_PROCESSINGNAME, OrderHistoryData_jcls():f_PROCESSING ) )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, OrderHistoryData_jcls():f_CANCELLEDNAME, OrderHistoryData_jcls():f_CANCELLED ) )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, OrderHistoryData_jcls():f_PARTIALLYSHIPPEDNAME, OrderHistoryData_jcls():f_PARTIALLYSHIPPED ) )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, OrderHistoryData_jcls():f_SHIPPEDNAME, OrderHistoryData_jcls():f_SHIPPED ) )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, GLOBALS2_jcls():f_VIEWNAME, GLOBALS2_jcls():f_VIEW ) )
            jvrv := l_node
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76182
            IF ValType( jvcN76182 ) != "C"
                jvcN76182 := JR_Caught( jvcN76182 )
                IF JR_InstanceOf( jvcN76182, "Exception" )
                l_e := jvcN76182
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN76182 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS OrderHistoryView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS OrderHistoryView
   LOCAL jvrv, jvx := "", jvcN77632, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77632
            IF ValType( jvcN77632 ) != "C"
                jvcN77632 := JR_Caught( jvcN77632 )
                IF JR_InstanceOf( jvcN77632, "Exception" )
                l_e := jvcN77632
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN77632 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



