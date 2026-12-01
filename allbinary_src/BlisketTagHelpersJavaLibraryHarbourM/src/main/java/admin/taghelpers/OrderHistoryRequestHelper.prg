// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderHistoryRequestHelper INHERIT TagHelper
   VAR f_logUtil
   VAR f_abeClientInformation
   VAR f_request
   VAR f_id
   VAR f_groupId
   VAR f_status
   METHOD initFields_OrderHistoryRequestHelper()
   METHOD jinit_OrderHistoryRequestHelper_2(l_hashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD setOrderStatus_0()
   METHOD setOrderStatus_1(l_newStatus)
ENDCLASS

CREATE CLASS OrderHistoryRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHistoryRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistoryRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistoryRequestHelper_jstatics
   RETURN Self

METHOD initFields_OrderHistoryRequestHelper() CLASS OrderHistoryRequestHelper
   OrderHistoryRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OrderHistoryRequestHelper_2(l_hashMap, l_pageContext) CLASS OrderHistoryRequestHelper
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_OrderHistoryRequestHelper()
        Self:f_request := l_pageContext:getRequest_0()
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS OrderHistoryRequestHelper
        Self:f_id := Self:f_request:getParameter_1( OrderData_jcls():f_ID )
        Self:f_groupId := Self:f_request:getParameter_1( ShippingMethodData_jcls():f_GROUP )
        Self:f_status := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_STATUS )
    RETURN NIL

    
METHOD setOrderStatus_0() CLASS OrderHistoryRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN73752, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_groupId:compareTo_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO ) != 0 )
                IF OrderItemsEntityFactory_jcls():getInstance_0():isEverythingShipped_1( Self:f_id )
                    Self:f_status := OrderHistoryData_jcls():f_SHIPPED
                ELSE
                    Self:f_status := OrderHistoryData_jcls():f_PARTIALLYSHIPPED
                ENDIF
            ENDIF
            l_success := ( e"Status successfully set to: " + Self:f_status )
            OrderHistoryEntityFactory_jcls():getInstance_0():setStatus_2( Self:f_id, Self:f_status )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( e"Success", Self, e"setOrderStatus()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73752
            IF ValType( jvcN73752 ) != "C"
                jvcN73752 := JR_Caught( jvcN73752 )
                IF JR_InstanceOf( jvcN73752, "Exception" )
                l_e := jvcN73752
            l_error := e"Failed to set order status"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setOrderStatus()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73752 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD setOrderStatus_1(l_newStatus) CLASS OrderHistoryRequestHelper
   LOCAL l_success, l_orderHistory, jvrv, jvx := "", jvcN74399, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( l_newStatus == NIL )
                l_newStatus := Self:f_status
            ENDIF
            l_success := ( e"Status successfully set to: " + l_newStatus )
            OrderHistoryEntityFactory_jcls():getInstance_0():setStatus_2( Self:f_id, l_newStatus )
            l_orderHistory := OrderHistoryEntityFactory_jcls():getInstance_0():getOrder_1( Self:f_id )
            OrderStatusEmail():jinit_OrderStatusEmail_2( Self:f_abeClientInformation, l_orderHistory ):process_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( e"Success", Self, e"setOrderStatus()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74399
            IF ValType( jvcN74399 ) != "C"
                jvcN74399 := JR_Caught( jvcN74399 )
                IF JR_InstanceOf( jvcN74399, "Exception" )
                l_e := jvcN74399
            l_error := e"Failed to view order table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setOrderStatus(newStatus)", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN74399 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



