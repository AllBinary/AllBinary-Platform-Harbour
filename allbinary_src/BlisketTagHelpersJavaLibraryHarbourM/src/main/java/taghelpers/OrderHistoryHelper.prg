// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS OrderHistoryHelper INHERIT TagHelper
   VAR f_logUtil
   VAR f_weblisketSession
   VAR f_storeFrontInterface
   VAR f_propertiesHashMap
   VAR f_pageContext
   VAR f_request
   VAR f_streetAddress
   VAR f_id
   VAR f_groupId
   VAR f_status
   VAR f_newStatus
   METHOD initFields_OrderHistoryHelper()
   METHOD jinit_OrderHistoryHelper_2(l_propertiesHashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD setOrderStatus_0()
ENDCLASS

CREATE CLASS OrderHistoryHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHistoryHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistoryHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistoryHelper_jstatics
   RETURN Self

METHOD initFields_OrderHistoryHelper() CLASS OrderHistoryHelper
   OrderHistoryHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OrderHistoryHelper_2(l_propertiesHashMap, l_pageContext) CLASS OrderHistoryHelper
   LOCAL l_storeName
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_OrderHistoryHelper()
        Self:f_propertiesHashMap := l_propertiesHashMap
        Self:f_pageContext := l_pageContext
        Self:f_request := l_pageContext:getRequest_0()
        l_storeName := l_propertiesHashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        Self:f_newStatus := l_propertiesHashMap:get_1( OrderHistoryData_jcls():f_STATUS )
        IF ( l_storeName != NIL )
            Self:f_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_storeName )
        ENDIF
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS OrderHistoryHelper
        Self:f_id := Self:f_request:getParameter_1( OrderData_jcls():f_ID )
        Self:f_groupId := Self:f_request:getParameter_1( ShippingMethodData_jcls():f_GROUP )
        IF ( Self:f_newStatus == NIL )
            Self:f_newStatus := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_STATUS )
        ENDIF
    RETURN NIL

    
METHOD setOrderStatus_0() CLASS OrderHistoryHelper
   LOCAL l_success, l_orderReviewInterface, l_status, jvrv, jvx := "", l_orderHistoryEntityInterface, jvcN74530, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := ( e"Status successfully set to: " + Self:f_status )
            l_orderReviewInterface := OrderHistoryFactory_jcls():getInstance_1( Self:f_id )
            l_status := l_orderReviewInterface:getStatus_0()
            IF ( l_status:compareTo_1( OrderHistoryData_jcls():f_CANCELLED ) == 0 )
                jvrv := ( ( e"Order " + Self:f_id ) + e" Already Cancelled<br/>" )
                jvx := "r"
                Break( JR_Esc() )
            ELSEIF ( l_status:compareTo_1( OrderHistoryData_jcls():f_SHIPPED ) == 0 )
                jvrv := ( ( e"Order " + Self:f_id ) + e" Already Shipped. You can't cancel a shipped order.<br/>" )
                jvx := "r"
                Break( JR_Esc() )
            ELSEIF ( l_status:compareTo_1( OrderHistoryData_jcls():f_PREPROCESSING ) == 0 )
                jvrv := ( ( e"Order " + Self:f_id ) + e" has been cancelled.<br/>" )
                jvx := "r"
                Break( JR_Esc() )
            ELSEIF ( l_status:compareTo_1( OrderHistoryData_jcls():f_PARTIALLYSHIPPED ) == 0 )
                jvrv := ( ( e"Order " + Self:f_id ) + e" Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>" )
                jvx := "r"
                Break( JR_Esc() )
            ELSEIF ( l_status:compareTo_1( OrderHistoryData_jcls():f_PROCESSING ) == 0 )
                l_orderHistoryEntityInterface := OrderHistoryEntityFactory_jcls():getInstance_0()
                l_orderHistoryEntityInterface:setStatus_2( Self:f_id, Self:f_newStatus )
                jvrv := ( ( e"Order " + Self:f_id ) + e" has been cancelled.<br/>" )
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"setOrderStatus()" )
            ENDIF
            jvrv := e"Error Setting Order Status"
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74530
            IF ValType( jvcN74530 ) != "C"
                jvcN74530 := JR_Caught( jvcN74530 )
                IF JR_InstanceOf( jvcN74530, "Exception" )
                l_e := jvcN74530
            l_error := e"Failed to set order status"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setOrderStatus()", l_e )
            ENDIF
            RETURN ( ( ( ( l_error + e"<br/>" ) + e"Exception: " ) + JR_Str( l_e ) ) + e"<br/>" )
                ELSE
                    Break( jvcN74530 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



