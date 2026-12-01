// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.order
#include "hbclass.ch"

CREATE CLASS OrderHistory INHERIT Order
   VAR f_userName
   VAR f_shippingAddress
   VAR f_billingAddress
   VAR f_payment
   VAR f_shipDate
   VAR f_orderDate
   VAR f_transDate
   VAR f_cancelDate
   VAR f_status
   VAR f_subTotal
   VAR f_shippingCost
   VAR f_taxes
   VAR f_total
   METHOD initFields_OrderHistory()
   METHOD jifaces()
   METHOD jinit_OrderHistory_1(l_basketInterface)
   METHOD jinit_OrderHistory_2_BasketInter_fffe5b198e(l_basketInterface, l_orderHistory)
   METHOD jinit_OrderHistory_2_BasketInterface_HashMap(l_basketInterface, l_orderHistoryHashMap)
   METHOD setUserName_1(l_value)
   METHOD setDefaultShippingAddress_1(l_shippingAddress)
   METHOD setBillingAddress_1(l_billingAddress)
   METHOD setPaymentInfo_1(l_payment)
   METHOD setShipDate_1(l_value)
   METHOD setOrderDate_1(l_value)
   METHOD setTransDate_1(l_value)
   METHOD setCancelDate_1(l_value)
   METHOD setStatus_1(l_value)
   METHOD setSubTotal_1(l_value)
   METHOD setShippingCost_1(l_value)
   METHOD setTaxes_1(l_value)
   METHOD setTotal_1(l_value)
   METHOD getUserName_0()
   METHOD getShippingAddress_0()
   METHOD getBillingAddress_0()
   METHOD getPaymentInfo_0()
   METHOD getShipDate_0()
   METHOD getOrderDate_0()
   METHOD getTransDate_0()
   METHOD getCancelDate_0()
   METHOD getStatus_0()
   METHOD getSubTotal_0()
   METHOD getShippingCost_0()
   METHOD getTaxes_0()
   METHOD getTotal_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD getPaymentMethod_0()
   METHOD jinit_OrderHistory_2(a1, a2)
ENDCLASS

CREATE CLASS OrderHistory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHistory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistory_jstatics
   RETURN Self

METHOD initFields_OrderHistory() CLASS OrderHistory
   OrderHistory_jcls()
   RETURN Self

METHOD jifaces() CLASS OrderHistory
   RETURN " OrderHistoryInterface " + ::Order:jifaces()

    
METHOD jinit_OrderHistory_1(l_basketInterface) CLASS OrderHistory
        ::Order:jinit_Order_1( l_basketInterface )
        ::initFields_OrderHistory()
   RETURN Self

    
METHOD jinit_OrderHistory_2_BasketInter_fffe5b198e(l_basketInterface, l_orderHistory) CLASS OrderHistory
        ::Order:jinit_Order_6( l_orderHistory:getStoreName_0(), l_basketInterface, l_orderHistory:getId_0(), l_orderHistory:getShippingMethod_0(), l_orderHistory:getSpecial_0(), l_orderHistory:getPaymentMethod_0() )
        ::initFields_OrderHistory()
        Self:f_userName := l_orderHistory:getUserName_0()
        Self:f_shippingAddress := l_orderHistory:getShippingAddress_0()
        Self:f_billingAddress := l_orderHistory:getBillingAddress_0()
        Self:f_payment := l_orderHistory:getPaymentInfo_0()
        Self:f_shipDate := l_orderHistory:getShipDate_0()
        Self:f_orderDate := l_orderHistory:getOrderDate_0()
        Self:f_transDate := l_orderHistory:getTransDate_0()
        Self:f_cancelDate := l_orderHistory:getCancelDate_0()
        Self:f_status := l_orderHistory:getStatus_0()
        Self:f_subTotal := l_orderHistory:getSubTotal_0()
        Self:f_shippingCost := l_orderHistory:getShippingCost_0()
        Self:f_taxes := l_orderHistory:getTaxes_0()
        Self:f_total := l_orderHistory:getTotal_0()
        ::Order:setUserComments_1( l_orderHistory:getUserComments_0() )
        ::Order:setUserCancelComments_1( l_orderHistory:getUserCancelComments_0() )
        ::Order:setStoreComments_1( l_orderHistory:getStoreComments_0() )
        ::Order:setStoreCancelComments_1( l_orderHistory:getStoreCancelComments_0() )
   RETURN Self

    
METHOD jinit_OrderHistory_2_BasketInterface_HashMap(l_basketInterface, l_orderHistoryHashMap) CLASS OrderHistory
        ::Order:jinit_Order_6( l_orderHistoryHashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME ), l_basketInterface, l_orderHistoryHashMap:get_1( OrderData_jcls():f_ID ), l_orderHistoryHashMap:get_1( ShippingMethodData_jcls():f_NAME ), l_orderHistoryHashMap:get_1( EntryData_jcls():getInstance_0():f_SPECIAL ), l_orderHistoryHashMap:get_1( PaymentData_jcls():f_METHOD ) )
        ::initFields_OrderHistory()
        Self:f_shippingAddress := StreetAddress():jinit_StreetAddress_6( l_orderHistoryHashMap:get_1( ShippingAddressData_jcls():f_NAME ), l_orderHistoryHashMap:get_1( ShippingAddressData_jcls():f_STREET ), l_orderHistoryHashMap:get_1( ShippingAddressData_jcls():f_CITY ), l_orderHistoryHashMap:get_1( ShippingAddressData_jcls():f_STATE ), l_orderHistoryHashMap:get_1( ShippingAddressData_jcls():f_CODE ), l_orderHistoryHashMap:get_1( ShippingAddressData_jcls():f_COUNTRY ) )
        Self:f_billingAddress := StreetAddress():jinit_StreetAddress_6( l_orderHistoryHashMap:get_1( BillingAddressData_jcls():f_NAME ), l_orderHistoryHashMap:get_1( BillingAddressData_jcls():f_STREET ), l_orderHistoryHashMap:get_1( BillingAddressData_jcls():f_CITY ), l_orderHistoryHashMap:get_1( BillingAddressData_jcls():f_STATE ), l_orderHistoryHashMap:get_1( BillingAddressData_jcls():f_CODE ), l_orderHistoryHashMap:get_1( BillingAddressData_jcls():f_COUNTRY ) )
        Self:f_payment := JPayment():jinit_JPayment_1( l_orderHistoryHashMap )
        Self:f_userName := l_orderHistoryHashMap:get_1( UserData_jcls():f_USERNAME )
        Self:f_orderDate := l_orderHistoryHashMap:get_1( OrderHistoryData_jcls():f_ORDERDATE )
        Self:f_shipDate := l_orderHistoryHashMap:get_1( OrderHistoryData_jcls():f_SHIPPEDDATE )
        Self:f_transDate := l_orderHistoryHashMap:get_1( OrderHistoryData_jcls():f_TRANSDATE )
        Self:f_cancelDate := l_orderHistoryHashMap:get_1( OrderHistoryData_jcls():f_CANCELDATE )
        Self:f_status := l_orderHistoryHashMap:get_1( OrderHistoryData_jcls():f_STATUS )
        Self:f_subTotal := Money():jinit_Money_1( l_orderHistoryHashMap:get_1( OrderHistoryData_jcls():f_SUBTOTAL ) )
        Self:f_total := Money():jinit_Money_1( l_orderHistoryHashMap:get_1( OrderHistoryData_jcls():f_TOTAL ) )
        Self:f_shippingCost := Money():jinit_Money_1( l_orderHistoryHashMap:get_1( OrderHistoryData_jcls():f_SHIPPINGCOST ) )
        Self:f_taxes := Money():jinit_Money_1( l_orderHistoryHashMap:get_1( OrderHistoryData_jcls():f_TAX ) )
        ::Order:setUserComments_1( l_orderHistoryHashMap:get_1( OrderData_jcls():f_CUSTOMERCOMMENT ) )
        ::Order:setUserCancelComments_1( l_orderHistoryHashMap:get_1( OrderData_jcls():f_CUSTOMERCANCELCOMMENT ) )
        ::Order:setStoreComments_1( l_orderHistoryHashMap:get_1( OrderData_jcls():f_STORECOMMENT ) )
        ::Order:setStoreCancelComments_1( l_orderHistoryHashMap:get_1( OrderData_jcls():f_STORECANCELCOMMENT ) )
   RETURN Self

    
METHOD setUserName_1(l_value) CLASS OrderHistory
        Self:f_userName := l_value
    RETURN NIL

    
METHOD setDefaultShippingAddress_1(l_shippingAddress) CLASS OrderHistory
        Self:f_shippingAddress := l_shippingAddress
    RETURN NIL

    
METHOD setBillingAddress_1(l_billingAddress) CLASS OrderHistory
        Self:f_billingAddress := l_billingAddress
    RETURN NIL

    
METHOD setPaymentInfo_1(l_payment) CLASS OrderHistory
        Self:f_payment := l_payment
    RETURN NIL

    
METHOD setShipDate_1(l_value) CLASS OrderHistory
        Self:f_shipDate := l_value
    RETURN NIL

    
METHOD setOrderDate_1(l_value) CLASS OrderHistory
        Self:f_orderDate := l_value
    RETURN NIL

    
METHOD setTransDate_1(l_value) CLASS OrderHistory
        Self:f_transDate := l_value
    RETURN NIL

    
METHOD setCancelDate_1(l_value) CLASS OrderHistory
        Self:f_cancelDate := l_value
    RETURN NIL

    
METHOD setStatus_1(l_value) CLASS OrderHistory
        Self:f_status := l_value
    RETURN NIL

    
METHOD setSubTotal_1(l_value) CLASS OrderHistory
        Self:f_subTotal := l_value
    RETURN NIL

    
METHOD setShippingCost_1(l_value) CLASS OrderHistory
        Self:f_shippingCost := l_value
    RETURN NIL

    
METHOD setTaxes_1(l_value) CLASS OrderHistory
        Self:f_taxes := l_value
    RETURN NIL

    
METHOD setTotal_1(l_value) CLASS OrderHistory
        Self:f_total := l_value
    RETURN NIL

    
METHOD getUserName_0() CLASS OrderHistory
        RETURN Self:f_userName

    
METHOD getShippingAddress_0() CLASS OrderHistory
        RETURN Self:f_shippingAddress

    
METHOD getBillingAddress_0() CLASS OrderHistory
        RETURN Self:f_billingAddress

    
METHOD getPaymentInfo_0() CLASS OrderHistory
        RETURN Self:f_payment

    
METHOD getShipDate_0() CLASS OrderHistory
        RETURN Self:f_shipDate

    
METHOD getOrderDate_0() CLASS OrderHistory
        RETURN Self:f_orderDate

    
METHOD getTransDate_0() CLASS OrderHistory
        RETURN Self:f_transDate

    
METHOD getCancelDate_0() CLASS OrderHistory
        RETURN Self:f_cancelDate

    
METHOD getStatus_0() CLASS OrderHistory
        RETURN Self:f_status

    
METHOD getSubTotal_0() CLASS OrderHistory
        RETURN Self:f_subTotal

    
METHOD getShippingCost_0() CLASS OrderHistory
        RETURN Self:f_shippingCost

    
METHOD getTaxes_0() CLASS OrderHistory
        RETURN Self:f_taxes

    
METHOD getTotal_0() CLASS OrderHistory
        RETURN Self:f_total

    
METHOD toHashMap_0() CLASS OrderHistory
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( UserData_jcls():f_USERNAME, Self:f_userName )
        l_hashMap:put_2( OrderHistoryData_jcls():f_ORDERDATE, Self:f_orderDate )
        l_hashMap:put_2( OrderHistoryData_jcls():f_SHIPPEDDATE, Self:f_shipDate )
        l_hashMap:put_2( OrderHistoryData_jcls():f_TRANSDATE, Self:f_transDate )
        l_hashMap:put_2( OrderHistoryData_jcls():f_CANCELDATE, Self:f_cancelDate )
        l_hashMap:put_2( OrderHistoryData_jcls():f_ORDERDATEFORMATTED, JDate():jinit_JDate_1( Self:f_orderDate:longValue_0() ):toString_0() )
        l_hashMap:put_2( OrderHistoryData_jcls():f_SHIPPEDDATEFORMATTED, JDate():jinit_JDate_1( Self:f_shipDate:longValue_0() ):toString_0() )
        l_hashMap:put_2( OrderHistoryData_jcls():f_TRANSDATEFORMATTED, JDate():jinit_JDate_1( Self:f_transDate:longValue_0() ):toString_0() )
        l_hashMap:put_2( OrderHistoryData_jcls():f_CANCELDATEFORMATTED, JDate():jinit_JDate_1( Self:f_cancelDate:longValue_0() ):toString_0() )
        l_hashMap:put_2( OrderHistoryData_jcls():f_STATUS, Self:f_status )
        l_hashMap:put_2( OrderHistoryData_jcls():f_SUBTOTAL, Self:f_subTotal:toString_0() )
        l_hashMap:put_2( OrderHistoryData_jcls():f_TOTAL, Self:f_total:toString_0() )
        l_hashMap:put_2( OrderHistoryData_jcls():f_SHIPPINGCOST, Self:f_shippingCost:toString_0() )
        l_hashMap:put_2( OrderHistoryData_jcls():f_TAX, Self:f_taxes:toString_0() )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS OrderHistory
   LOCAL l_hashMap, l_keySet, l_keyArray, l_size, l_node, l_billingAddressNode, l_shippingAddressNode, l_i, jvforN77793, l_name, l_value
        l_hashMap := ::toHashMap_0()
        l_keySet := l_hashMap:keySet_0()
        l_keyArray := l_keySet:toArray_0()
        l_size := Len( l_keyArray )
        l_node := l_document:createElement_1( OrderHistoryData_jcls():f_ORDERHISTORY )
        l_node:appendChild_1( ::Order:toXmlNode_1( l_document ) )
        l_billingAddressNode := l_document:createElement_1( BillingAddressData_jcls():f_BILLINGADDRESS )
        l_billingAddressNode:appendChild_1( Self:f_billingAddress:toXmlNode_1( l_document ) )
        l_shippingAddressNode := l_document:createElement_1( ShippingAddressData_jcls():f_SHIPPINGADDRESS )
        l_shippingAddressNode:appendChild_1( Self:f_shippingAddress:toXmlNode_1( l_document ) )
        l_node:appendChild_1( l_billingAddressNode )
        l_node:appendChild_1( l_shippingAddressNode )
        l_node:appendChild_1( Self:f_payment:toXmlNode_1( l_document ) )
        l_i := 0
        jvforN77793 := .T.
        DO WHILE IIF( jvforN77793, ( jvforN77793 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_name := l_keyArray[ l_i + 1 ]
            l_value := l_hashMap:get_1( l_name )
            l_value := StringUtil_jcls():getInstance_0():getNonNull_1( l_value )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, l_name, l_value ) )
        ENDDO
        RETURN l_node

    
METHOD getPaymentMethod_0() CLASS OrderHistory
        RETURN ::Order:getPaymentMethod_0()


METHOD jinit_OrderHistory_2(a1, a2) CLASS OrderHistory
    IF JR_IsA(a1, "BasketInterface") .AND. JR_IsA(a2, "OrderHistory")
        RETURN ::jinit_OrderHistory_2_BasketInter_fffe5b198e(a1, a2)
    ENDIF
    IF JR_IsA(a1, "BasketInterface") .AND. JR_IsA(a2, "HashMap")
        RETURN ::jinit_OrderHistory_2_BasketInterface_HashMap(a1, a2)
    ENDIF
    RETURN ::jinit_OrderHistory_2_BasketInter_fffe5b198e(a1, a2)


