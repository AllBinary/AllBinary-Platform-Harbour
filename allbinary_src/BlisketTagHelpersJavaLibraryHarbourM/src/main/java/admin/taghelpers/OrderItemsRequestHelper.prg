// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderItemsRequestHelper INHERIT TagHelper
   VAR f_logUtil
   VAR f_request
   VAR f_id
   VAR f_groupId
   VAR f_status
   METHOD initFields_OrderItemsRequestHelper()
   METHOD jinit_OrderItemsRequestHelper_2(l_hashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD setOrderStatus_1(l_newStatus)
   METHOD setOrderStatus_0()
ENDCLASS

CREATE CLASS OrderItemsRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderItemsRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderItemsRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderItemsRequestHelper_jstatics
   RETURN Self

METHOD initFields_OrderItemsRequestHelper() CLASS OrderItemsRequestHelper
   OrderItemsRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OrderItemsRequestHelper_2(l_hashMap, l_pageContext) CLASS OrderItemsRequestHelper
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_OrderItemsRequestHelper()
        Self:f_request := l_pageContext:getRequest_0()
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS OrderItemsRequestHelper
        Self:f_id := Self:f_request:getParameter_1( OrderData_jcls():f_ID )
        Self:f_groupId := Self:f_request:getParameter_1( ShippingMethodData_jcls():f_GROUP )
        Self:f_status := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_STATUS )
    RETURN NIL

    
METHOD setOrderStatus_1(l_newStatus) CLASS OrderItemsRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN69834, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( l_newStatus == NIL )
                l_newStatus := Self:f_status
            ENDIF
            l_success := ( e"Status successfully set to: " + l_newStatus )
            OrderItemsEntityFactory_jcls():getInstance_0():setStatus_3( Self:f_id, Self:f_groupId, l_newStatus )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"setOrderStatus(newStatus)" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69834
            IF ValType( jvcN69834 ) != "C"
                jvcN69834 := JR_Caught( jvcN69834 )
                IF JR_InstanceOf( jvcN69834, "Exception" )
                l_e := jvcN69834
            l_error := e"Failed to view order table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setOrderStatus(newStatus)", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN69834 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD setOrderStatus_0() CLASS OrderItemsRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN70360, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := ( e"Status successfully set to: " + Self:f_status )
            OrderItemsEntityFactory_jcls():getInstance_0():setStatus_3( Self:f_id, Self:f_groupId, Self:f_status )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"setOrderStatus(newStatus)" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70360
            IF ValType( jvcN70360 ) != "C"
                jvcN70360 := JR_Caught( jvcN70360 )
                IF JR_InstanceOf( jvcN70360, "Exception" )
                l_e := jvcN70360
            l_error := e"Failed to view order table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setOrderStatus(newStatus)", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70360 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



