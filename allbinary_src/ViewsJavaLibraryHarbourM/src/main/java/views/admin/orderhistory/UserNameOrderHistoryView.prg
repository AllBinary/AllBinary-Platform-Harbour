// Generated Code Do Not Modify
// package views.admin.orderhistory
#include "hbclass.ch"

CREATE CLASS UserNameOrderHistoryView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_request
   VAR f_userName
   VAR f_shipped
   VAR f_partiallyShipped
   VAR f_processing
   VAR f_preprocessing
   VAR f_cancelled
   VAR f_ON
   METHOD initFields_UserNameOrderHistoryView()
   METHOD jifaces()
   METHOD jinit_UserNameOrderHistoryView_1(l_transformInfoInterface)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
   METHOD toXmlNode_1(l_document)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS UserNameOrderHistoryView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserNameOrderHistoryView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserNameOrderHistoryView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserNameOrderHistoryView_jstatics
   RETURN Self

METHOD initFields_UserNameOrderHistoryView() CLASS UserNameOrderHistoryView
   UserNameOrderHistoryView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_ON := e"on"
   RETURN Self

METHOD jifaces() CLASS UserNameOrderHistoryView
   RETURN " ValidationComponentInterface DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_UserNameOrderHistoryView_1(l_transformInfoInterface) CLASS UserNameOrderHistoryView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_UserNameOrderHistoryView()
        Self:f_request := ::getPageContext_0():getRequest_0()
        Self:f_userName := Self:f_request:getParameter_1( UserData_jcls():f_USERNAME )
        Self:f_preprocessing := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_PREPROCESSINGNAME )
        Self:f_shipped := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_SHIPPEDNAME )
        Self:f_partiallyShipped := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_PARTIALLYSHIPPEDNAME )
        Self:f_processing := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_PROCESSINGNAME )
        Self:f_cancelled := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_CANCELLEDNAME )
   RETURN Self

    
METHOD addDomNodeInterfaces_0() CLASS UserNameOrderHistoryView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS UserNameOrderHistoryView
   LOCAL jvrv, jvx := "", jvcN76730, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76730
            IF ValType( jvcN76730 ) != "C"
                jvcN76730 := JR_Caught( jvcN76730 )
                IF JR_InstanceOf( jvcN76730, "Exception" )
                l_e := jvcN76730
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN76730 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS UserNameOrderHistoryView
   LOCAL l_node, l_orderHistoryEntity, l_orderReviewVector, l_size, l_index, jvforN77187, l_orderHistory, l_orderHistoryNode, l_orderNode, jvrv, jvx := "", jvcN76978, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_node := l_document:createElement_1( OrderData_jcls():f_ORDERS )
            l_orderHistoryEntity := OrderHistoryEntity():jinit_OrderHistoryEntity_0()
            l_orderReviewVector := l_orderHistoryEntity:getOrders_1( Self:f_userName )
            l_size := l_orderReviewVector:size_0()
            l_index := 0
            jvforN77187 := .T.
            DO WHILE IIF( jvforN77187, ( jvforN77187 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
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
        RECOVER USING jvcN76978
            IF ValType( jvcN76978 ) != "C"
                jvcN76978 := JR_Caught( jvcN76978 )
                IF JR_InstanceOf( jvcN76978, "Exception" )
                l_e := jvcN76978
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN76978 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isValid_0() CLASS UserNameOrderHistoryView
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( e"Started", Self, Self:f_commonStrings:f_IS_VALID )
        ENDIF
        IF ( JR_Eq( UserName_jcls():getInstance_0():isValid_1( Self:f_userName ), .T. ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD toValidationInfoDoc_0() CLASS UserNameOrderHistoryView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS UserNameOrderHistoryView
        RETURN NIL

    
METHOD validationInfo_0() CLASS UserNameOrderHistoryView
        IF ( Self:f_userName == NIL )
            RETURN e"No User Name Specified<br />"
        ENDIF
        IF ( JR_Eq( UserName_jcls():getInstance_0():isValid_1( Self:f_userName ), .F. ) )
            RETURN e"Invalid User Name<br />"
        ENDIF
        RETURN e"Unknown Error<br />"

    
METHOD getTransformInfoInterface_0() CLASS UserNameOrderHistoryView
        RETURN ::HttpStoreComponentView:getTransformInfoInterface_0()



