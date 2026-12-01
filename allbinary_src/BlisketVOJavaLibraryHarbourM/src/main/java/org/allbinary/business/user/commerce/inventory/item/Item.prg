// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item
#include "hbclass.ch"

CREATE CLASS Item INHERIT BasicItem
   VAR f_group
   VAR f_tax
   VAR f_shippingType
   VAR f_shippingCost
   VAR f_shippedDate
   VAR f_shippingAddress
   VAR f_special
   METHOD initFields_Item()
   METHOD jifaces()
   METHOD jinit_Item_1(l_itemHashMap)
   METHOD jinit_Item_0()
   METHOD setData_1(l_itemHashMap)
   METHOD setGroup_1(l_value)
   METHOD setTax_1(l_value)
   METHOD setShippingType_1(l_value)
   METHOD setShippingCost_1(l_value)
   METHOD setShippingAddress_1(l_value)
   METHOD setSpecial_1(l_value)
   METHOD getGroup_0()
   METHOD getTax_0()
   METHOD getShippingType_0()
   METHOD getShippingCost_0()
   METHOD getShippingAddress_0()
   METHOD getSpecial_0()
   METHOD toHashMap_0()
ENDCLASS

CREATE CLASS Item_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Item_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Item_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Item_jstatics
   RETURN Self

METHOD initFields_Item() CLASS Item
   Item_jcls()
   RETURN Self

METHOD jifaces() CLASS Item
   RETURN " OrderItemInterface " + ::BasicItem:jifaces()

    
METHOD jinit_Item_1(l_itemHashMap) CLASS Item
        ::BasicItem:jinit_BasicItem_1( l_itemHashMap )
        ::initFields_Item()
        ::setData_1( l_itemHashMap )
   RETURN Self

    
METHOD jinit_Item_0() CLASS Item
   LOCAL l_EMPTY
   ::BasicItem:jinit_BasicItem_0()
   ::initFields_Item()
        l_EMPTY := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        Self:f_group := l_EMPTY
        Self:f_tax := l_EMPTY
        Self:f_shippingType := l_EMPTY
        Self:f_shippingCost := l_EMPTY
        Self:f_shippingAddress := StreetAddress():jinit_StreetAddress_0()
   RETURN Self

    
METHOD setData_1(l_itemHashMap) CLASS Item
        Self:f_group := l_itemHashMap:get_1( ShippingMethodData_jcls():f_GROUP )
        Self:f_tax := l_itemHashMap:get_1( OrderHistoryData_jcls():f_TAX )
        Self:f_shippingType := l_itemHashMap:get_1( ShippingMethodData_jcls():f_NAME )
        Self:f_shippingCost := l_itemHashMap:get_1( ShippingMethodData_jcls():f_COST )
        Self:f_shippedDate := l_itemHashMap:get_1( OrderHistoryData_jcls():f_SHIPPEDDATE )
        l_itemHashMap:put_2( StreetAddressData_jcls():f_NAME, l_itemHashMap:get_1( ShippingAddressData_jcls():f_NAME ) )
        l_itemHashMap:put_2( StreetAddressData_jcls():f_STREET, l_itemHashMap:get_1( ShippingAddressData_jcls():f_STREET ) )
        l_itemHashMap:put_2( StreetAddressData_jcls():f_CITY, l_itemHashMap:get_1( ShippingAddressData_jcls():f_CITY ) )
        l_itemHashMap:put_2( StreetAddressData_jcls():f_STATE, l_itemHashMap:get_1( ShippingAddressData_jcls():f_STATE ) )
        l_itemHashMap:put_2( StreetAddressData_jcls():f_CODE, l_itemHashMap:get_1( ShippingAddressData_jcls():f_CODE ) )
        l_itemHashMap:put_2( StreetAddressData_jcls():f_COUNTRY, l_itemHashMap:get_1( ShippingAddressData_jcls():f_COUNTRY ) )
        Self:f_shippingAddress := StreetAddress():jinit_StreetAddress_1( l_itemHashMap )
    RETURN NIL

    
METHOD setGroup_1(l_value) CLASS Item
        Self:f_group := l_value
    RETURN NIL

    
METHOD setTax_1(l_value) CLASS Item
        Self:f_tax := l_value
    RETURN NIL

    
METHOD setShippingType_1(l_value) CLASS Item
        Self:f_shippingType := l_value
    RETURN NIL

    
METHOD setShippingCost_1(l_value) CLASS Item
        Self:f_shippingCost := l_value
    RETURN NIL

    
METHOD setShippingAddress_1(l_value) CLASS Item
        Self:f_shippingAddress := l_value
    RETURN NIL

    
METHOD setSpecial_1(l_value) CLASS Item
        Self:f_special := l_value
    RETURN NIL

    
METHOD getGroup_0() CLASS Item
        RETURN Self:f_group

    
METHOD getTax_0() CLASS Item
        RETURN Self:f_tax

    
METHOD getShippingType_0() CLASS Item
        RETURN Self:f_shippingType

    
METHOD getShippingCost_0() CLASS Item
        RETURN Self:f_shippingCost

    
METHOD getShippingAddress_0() CLASS Item
        RETURN Self:f_shippingAddress

    
METHOD getSpecial_0() CLASS Item
        RETURN Self:f_special

    
METHOD toHashMap_0() CLASS Item
   LOCAL l_hashMap
        l_hashMap := ::BasicItem:toHashMap_0()
        l_hashMap:put_2( ShippingMethodData_jcls():f_GROUP, Self:f_group )
        l_hashMap:put_2( OrderHistoryData_jcls():f_TAX, Self:f_tax )
        l_hashMap:put_2( ShippingMethodData_jcls():f_NAME, Self:f_shippingType )
        l_hashMap:put_2( ShippingMethodData_jcls():f_COST, Self:f_shippingCost )
        l_hashMap:put_2( OrderHistoryData_jcls():f_SHIPPEDDATE, Self:f_shippedDate )
        l_hashMap:put_2( EntryData_jcls():getInstance_0():f_SPECIAL, Self:f_special )
        RETURN l_hashMap



