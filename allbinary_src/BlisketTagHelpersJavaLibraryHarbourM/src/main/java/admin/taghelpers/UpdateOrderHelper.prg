// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS UpdateOrderHelper INHERIT TagHelper
   VAR f_logUtil
   VAR f_request
   VAR f_entryId
   VAR f_orderId
   VAR f_userName
   VAR f_storeName
   VAR f_shipDate
   VAR f_orderDate
   VAR f_transDate
   VAR f_cancelDate
   VAR f_status
   VAR f_paymentMethod
   VAR f_name
   VAR f_type
   VAR f_expiration
   VAR f_number
   VAR f_encryption
   VAR f_billingName
   VAR f_billingStreet
   VAR f_billingCity
   VAR f_billingState
   VAR f_billingCode
   VAR f_billingCountry
   VAR f_shippingName
   VAR f_shippingStreet
   VAR f_shippingCity
   VAR f_shippingState
   VAR f_shippingCode
   VAR f_shippingCountry
   VAR f_shippingMethodName
   VAR f_subTotal
   VAR f_shippingCost
   VAR f_tax
   VAR f_total
   VAR f_special
   VAR f_userComment
   VAR f_userCancelComment
   VAR f_storeComment
   VAR f_storeCancelComment
   METHOD initFields_UpdateOrderHelper()
   METHOD jinit_UpdateOrderHelper_2(l_hashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS UpdateOrderHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateOrderHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateOrderHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateOrderHelper_jstatics
   RETURN Self

METHOD initFields_UpdateOrderHelper() CLASS UpdateOrderHelper
   UpdateOrderHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_UpdateOrderHelper_2(l_hashMap, l_pageContext) CLASS UpdateOrderHelper
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_UpdateOrderHelper()
        Self:f_request := l_pageContext:getRequest_0()
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS UpdateOrderHelper
        Self:f_entryId := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_ID )
        Self:f_orderId := Self:f_request:getParameter_1( OrderData_jcls():f_ID )
        Self:f_userName := Self:f_request:getParameter_1( UserData_jcls():f_USERNAME )
        Self:f_storeName := Self:f_request:getParameter_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        Self:f_shipDate := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_SHIPPEDDATE )
        Self:f_orderDate := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_ORDERDATE )
        Self:f_transDate := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_TRANSDATE )
        Self:f_cancelDate := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_CANCELDATE )
        Self:f_status := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_STATUS )
        Self:f_paymentMethod := Self:f_request:getParameter_1( PaymentData_jcls():f_METHOD )
        Self:f_name := Self:f_request:getParameter_1( PaymentData_jcls():f_NAME )
        Self:f_type := Self:f_request:getParameter_1( PaymentData_jcls():f_TYPE )
        Self:f_expiration := Self:f_request:getParameter_1( PaymentData_jcls():f_EXPIRATION )
        Self:f_number := Self:f_request:getParameter_1( PaymentData_jcls():f_NUMBER )
        Self:f_encryption := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_ENCRYPTION )
        Self:f_billingName := Self:f_request:getParameter_1( BillingAddressData_jcls():f_NAME )
        Self:f_billingStreet := Self:f_request:getParameter_1( BillingAddressData_jcls():f_STREET )
        Self:f_billingCity := Self:f_request:getParameter_1( BillingAddressData_jcls():f_CITY )
        Self:f_billingState := Self:f_request:getParameter_1( BillingAddressData_jcls():f_STATE )
        Self:f_billingCode := Self:f_request:getParameter_1( BillingAddressData_jcls():f_CODE )
        Self:f_billingCountry := Self:f_request:getParameter_1( BillingAddressData_jcls():f_COUNTRY )
        Self:f_shippingName := Self:f_request:getParameter_1( ShippingAddressData_jcls():f_NAME )
        Self:f_shippingStreet := Self:f_request:getParameter_1( ShippingAddressData_jcls():f_STREET )
        Self:f_shippingCity := Self:f_request:getParameter_1( ShippingAddressData_jcls():f_CITY )
        Self:f_shippingState := Self:f_request:getParameter_1( ShippingAddressData_jcls():f_STATE )
        Self:f_shippingCode := Self:f_request:getParameter_1( ShippingAddressData_jcls():f_CODE )
        Self:f_shippingCountry := Self:f_request:getParameter_1( ShippingAddressData_jcls():f_COUNTRY )
        Self:f_shippingMethodName := Self:f_request:getParameter_1( ShippingMethodData_jcls():f_NAME )
        Self:f_subTotal := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_SUBTOTAL )
        Self:f_shippingCost := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_SHIPPINGCOST )
        Self:f_tax := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_TAX )
        Self:f_total := Self:f_request:getParameter_1( OrderHistoryData_jcls():f_TOTAL )
        Self:f_special := Self:f_request:getParameter_1( EntryData_jcls():getInstance_0():f_SPECIAL )
        Self:f_userComment := Self:f_request:getParameter_1( OrderData_jcls():f_CUSTOMERCOMMENT )
        Self:f_userCancelComment := Self:f_request:getParameter_1( OrderData_jcls():f_CUSTOMERCANCELCOMMENT )
        Self:f_storeComment := Self:f_request:getParameter_1( OrderData_jcls():f_STORECOMMENT )
        Self:f_storeCancelComment := Self:f_request:getParameter_1( OrderData_jcls():f_STORECANCELCOMMENT )
    RETURN NIL

    
METHOD update_0() CLASS UpdateOrderHelper
   LOCAL l_success, l_orderHashMap, l_whereHashMap, jvrv, jvx := "", jvcN74873, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successful update"
            l_orderHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_orderHashMap:put_2( EntryData_jcls():getInstance_0():f_ID, Self:f_entryId )
            l_orderHashMap:put_2( OrderData_jcls():f_ID, Self:f_orderId )
            l_orderHashMap:put_2( UserData_jcls():f_USERNAME, ::f_userName )
            l_orderHashMap:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, Self:f_storeName )
            l_orderHashMap:put_2( OrderHistoryData_jcls():f_SHIPPEDDATE, ::f_shipDate )
            l_orderHashMap:put_2( OrderHistoryData_jcls():f_ORDERDATE, ::f_orderDate )
            l_orderHashMap:put_2( OrderHistoryData_jcls():f_TRANSDATE, ::f_transDate )
            l_orderHashMap:put_2( OrderHistoryData_jcls():f_CANCELDATE, ::f_cancelDate )
            l_orderHashMap:put_2( OrderHistoryData_jcls():f_STATUS, ::f_status )
            l_orderHashMap:put_2( PaymentData_jcls():f_METHOD, ::f_paymentMethod )
            l_orderHashMap:put_2( PaymentData_jcls():f_NAME, ::f_name )
            l_orderHashMap:put_2( PaymentData_jcls():f_TYPE, ::f_type )
            l_orderHashMap:put_2( PaymentData_jcls():f_EXPIRATION, ::f_expiration )
            l_orderHashMap:put_2( BillingAddressData_jcls():f_NAME, ::f_billingName )
            l_orderHashMap:put_2( BillingAddressData_jcls():f_STREET, ::f_billingStreet )
            l_orderHashMap:put_2( BillingAddressData_jcls():f_CITY, ::f_billingCity )
            l_orderHashMap:put_2( BillingAddressData_jcls():f_STATE, ::f_billingState )
            l_orderHashMap:put_2( BillingAddressData_jcls():f_CODE, ::f_billingCode )
            l_orderHashMap:put_2( BillingAddressData_jcls():f_COUNTRY, ::f_billingCountry )
            l_orderHashMap:put_2( ShippingAddressData_jcls():f_NAME, ::f_shippingName )
            l_orderHashMap:put_2( ShippingAddressData_jcls():f_STREET, ::f_shippingStreet )
            l_orderHashMap:put_2( ShippingAddressData_jcls():f_CITY, ::f_shippingCity )
            l_orderHashMap:put_2( ShippingAddressData_jcls():f_STATE, ::f_shippingState )
            l_orderHashMap:put_2( ShippingAddressData_jcls():f_CODE, ::f_shippingCode )
            l_orderHashMap:put_2( ShippingAddressData_jcls():f_COUNTRY, ::f_shippingCountry )
            l_orderHashMap:put_2( ShippingMethodData_jcls():f_NAME, Self:f_shippingMethodName )
            l_orderHashMap:put_2( OrderHistoryData_jcls():f_SUBTOTAL, Self:f_subTotal )
            l_orderHashMap:put_2( OrderHistoryData_jcls():f_SHIPPINGCOST, Self:f_shippingCost )
            l_orderHashMap:put_2( OrderHistoryData_jcls():f_TAX, Self:f_tax )
            l_orderHashMap:put_2( OrderHistoryData_jcls():f_TOTAL, Self:f_total )
            l_orderHashMap:put_2( EntryData_jcls():getInstance_0():f_SPECIAL, Self:f_special )
            l_orderHashMap:put_2( OrderData_jcls():f_CUSTOMERCOMMENT, Self:f_userComment )
            l_orderHashMap:put_2( OrderData_jcls():f_CUSTOMERCANCELCOMMENT, Self:f_userCancelComment )
            l_orderHashMap:put_2( OrderData_jcls():f_STORECOMMENT, Self:f_storeComment )
            l_orderHashMap:put_2( OrderData_jcls():f_STORECANCELCOMMENT, Self:f_storeCancelComment )
            l_whereHashMap:put_2( OrderData_jcls():f_ID, ::f_orderId )
            OrderHistoryEntityFactory_jcls():getInstance_0():update_2( l_whereHashMap, l_orderHashMap )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74873
            IF ValType( jvcN74873 ) != "C"
                jvcN74873 := JR_Caught( jvcN74873 )
                IF JR_InstanceOf( jvcN74873, "Exception" )
                l_e := jvcN74873
            l_error := e"Failed to update order table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN74873 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



