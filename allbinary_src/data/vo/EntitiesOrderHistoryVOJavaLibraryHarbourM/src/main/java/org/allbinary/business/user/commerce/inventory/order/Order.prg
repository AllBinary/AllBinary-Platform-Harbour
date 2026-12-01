// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.order
#include "hbclass.ch"

CREATE CLASS Order INHERIT JObject
   VAR f_basket
   VAR f_paymentMethod
   VAR f_shippingType
   VAR f_storeName
   VAR f_special
   VAR f_id
   VAR f_userComment
   VAR f_userCancelComment
   VAR f_storeComment
   VAR f_storeCancelComment
   METHOD initFields_Order()
   METHOD jifaces()
   METHOD jinit_Order_1(l_basket)
   METHOD jinit_Order_6(l_storeName, l_basket, l_id, l_shippingType, l_special, l_paymentMethod)
   METHOD isIdValid_0()
   METHOD isValid_0()
   METHOD getIdValidationInfo_0()
   METHOD setShippingMethod_1(l_shippingType)
   METHOD setPaymentMethod_1(l_value)
   METHOD setSpecial_1(l_special)
   METHOD setId_1(l_value)
   METHOD setStoreName_1(l_value)
   METHOD setUserComments_1(l_value)
   METHOD setUserCancelComments_1(l_value)
   METHOD setStoreComments_1(l_value)
   METHOD setStoreCancelComments_1(l_value)
   METHOD getBasket_0()
   METHOD getShippingMethod_0()
   METHOD getPaymentMethod_0()
   METHOD getSpecial_0()
   METHOD getId_0()
   METHOD getStoreName_0()
   METHOD getUserComments_0()
   METHOD getUserCancelComments_0()
   METHOD getStoreComments_0()
   METHOD getStoreCancelComments_0()
   METHOD reviewOrder_1(l_paymentMethod)
   METHOD viewOrder_1(l_paymentMethod)
   METHOD emailOrder_3(l_userName, l_paymentMethod, l_storeFrontInterface)
   METHOD toHashMapOrder_0()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS Order_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Order_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Order_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Order_jstatics
   RETURN Self

METHOD initFields_Order() CLASS Order
   Order_jcls()
   RETURN Self

METHOD jifaces() CLASS Order
   RETURN " OrderInterface Serializable " + ::JObject:jifaces()

    
METHOD jinit_Order_1(l_basket) CLASS Order
   ::JObject:jinit_JObject_0()
   ::initFields_Order()
        Self:f_basket := l_basket
        Self:f_id := NIL
        Self:f_shippingType := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD jinit_Order_6(l_storeName, l_basket, l_id, l_shippingType, l_special, l_paymentMethod) CLASS Order
   ::JObject:jinit_JObject_0()
   ::initFields_Order()
        Self:f_storeName := l_storeName
        Self:f_basket := l_basket
        Self:f_id := l_id
        Self:f_shippingType := l_shippingType
        Self:f_special := l_special
        Self:f_paymentMethod := l_paymentMethod
   RETURN Self

    
METHOD isIdValid_0() CLASS Order
        IF ( ( ( ( ::getId_0() == NIL ) .OR. ( ::getId_0():compareTo_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) == 0 ) ) .OR. ( ::getId_0():length_0() > OrderHistoryData_jcls():f_MAXIDLEN ) ) .OR. ( ! StringValidationUtil_jcls():getInstance_0():isNumber_1( ::getId_0() ) ) )
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD isValid_0() CLASS Order
        RETURN .T.

    
METHOD getIdValidationInfo_0() CLASS Order
   LOCAL l_EMPTY_STRING
        l_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        IF ( ( ( ( ::getId_0() == NIL ) .OR. ( ::getId_0():compareTo_1( l_EMPTY_STRING ) == 0 ) ) .OR. ( ::getId_0():length_0() > OrderHistoryData_jcls():f_MAXIDLEN ) ) .OR. ( ! StringValidationUtil_jcls():getInstance_0():isNumber_1( ::getId_0() ) ) )
            RETURN ( ( e"Please enter a valid order Id < " + JR_Str( OrderHistoryData_jcls():f_MAXIDLEN ) ) + e" digits in length.<br>" )
        ENDIF
        RETURN l_EMPTY_STRING

    
METHOD setShippingMethod_1(l_shippingType) CLASS Order
        Self:f_shippingType := l_shippingType
    RETURN NIL

    
METHOD setPaymentMethod_1(l_value) CLASS Order
        Self:f_paymentMethod := l_value
    RETURN NIL

    
METHOD setSpecial_1(l_special) CLASS Order
        Self:f_special := l_special
    RETURN NIL

    
METHOD setId_1(l_value) CLASS Order
        Self:f_id := l_value
    RETURN NIL

    
METHOD setStoreName_1(l_value) CLASS Order
        Self:f_storeName := l_value
    RETURN NIL

    
METHOD setUserComments_1(l_value) CLASS Order
        Self:f_userComment := l_value
    RETURN NIL

    
METHOD setUserCancelComments_1(l_value) CLASS Order
        Self:f_userCancelComment := l_value
    RETURN NIL

    
METHOD setStoreComments_1(l_value) CLASS Order
        Self:f_storeComment := l_value
    RETURN NIL

    
METHOD setStoreCancelComments_1(l_value) CLASS Order
        Self:f_storeCancelComment := l_value
    RETURN NIL

    
METHOD getBasket_0() CLASS Order
        RETURN Self:f_basket

    
METHOD getShippingMethod_0() CLASS Order
        RETURN Self:f_shippingType

    
METHOD getPaymentMethod_0() CLASS Order
        RETURN Self:f_paymentMethod

    
METHOD getSpecial_0() CLASS Order
        RETURN Self:f_special

    
METHOD getId_0() CLASS Order
        RETURN Self:f_id

    
METHOD getStoreName_0() CLASS Order
        RETURN Self:f_storeName

    
METHOD getUserComments_0() CLASS Order
        RETURN Self:f_userComment

    
METHOD getUserCancelComments_0() CLASS Order
        RETURN Self:f_userCancelComment

    
METHOD getStoreComments_0() CLASS Order
        RETURN Self:f_storeComment

    
METHOD getStoreCancelComments_0() CLASS Order
        RETURN Self:f_storeCancelComment

    
METHOD reviewOrder_1(l_paymentMethod) CLASS Order
        RETURN e"Create your own Order.reviewOrder"

    
METHOD viewOrder_1(l_paymentMethod) CLASS Order
        RETURN e"Create your own Order.viewOrder"

    
METHOD emailOrder_3(l_userName, l_paymentMethod, l_storeFrontInterface) CLASS Order
        RETURN e"Create your own Order.emailOrder"

    
METHOD toHashMapOrder_0() CLASS Order
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( PaymentData_jcls():f_METHOD, Self:f_paymentMethod )
        l_hashMap:put_2( ShippingMethodData_jcls():f_NAME, Self:f_shippingType )
        l_hashMap:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, Self:f_storeName )
        l_hashMap:put_2( EntryData_jcls():getInstance_0():f_SPECIAL, Self:f_special )
        l_hashMap:put_2( OrderData_jcls():f_ID, Self:f_id )
        l_hashMap:put_2( OrderData_jcls():f_CUSTOMERCOMMENT, Self:f_userComment )
        l_hashMap:put_2( OrderData_jcls():f_CUSTOMERCANCELCOMMENT, Self:f_userCancelComment )
        l_hashMap:put_2( OrderData_jcls():f_STORECOMMENT, Self:f_storeComment )
        l_hashMap:put_2( OrderData_jcls():f_STORECANCELCOMMENT, Self:f_storeCancelComment )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS Order
   LOCAL l_hashMap, l_keySet, l_keyArray, l_size, l_node, l_i, jvforN73843, l_name, l_value
        l_hashMap := ::toHashMapOrder_0()
        l_keySet := l_hashMap:keySet_0()
        l_keyArray := l_keySet:toArray_0()
        l_size := Len( l_keyArray )
        l_node := l_document:createElement_1( OrderData_jcls():f_ORDER )
        l_i := 0
        jvforN73843 := .T.
        DO WHILE IIF( jvforN73843, ( jvforN73843 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_name := l_keyArray[ l_i + 1 ]
            l_value := l_hashMap:get_1( l_name )
            l_value := StringUtil_jcls():getInstance_0():getNonNull_1( l_value )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, l_name, l_value ) )
        ENDDO
        RETURN l_node



