// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.basket
#include "hbclass.ch"

CREATE CLASS Basket INHERIT JObject
   VAR f_items
   METHOD initFields_Basket()
   METHOD jifaces()
   METHOD jinit_Basket_0()
   METHOD addItem_2(l_id, l_num)
   METHOD removeItem_1(l_id)
   METHOD adjustItem_2(l_id, l_num)
   METHOD getTotalWeight_0()
   METHOD getNumberOfItems_0()
   METHOD getIds_0()
   METHOD getItems_0()
   METHOD getNumberOf_1(l_product)
   METHOD getSubTotal_0()
ENDCLASS

CREATE CLASS Basket_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Basket_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Basket_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Basket_jstatics
   RETURN Self

METHOD initFields_Basket() CLASS Basket
   Basket_jcls()
    ::f_items := StdUtil_jcls():getInstance_0():createHashMap_0()
   RETURN Self

METHOD jifaces() CLASS Basket
   RETURN " BasketInterface Serializable " + ::JObject:jifaces()

    
METHOD jinit_Basket_0() CLASS Basket
   ::JObject:jinit_JObject_0()
   ::initFields_Basket()
   RETURN Self

    
METHOD addItem_2(l_id, l_num) CLASS Basket
   LOCAL l_oldNumStr, l_oldNumInt, l_numInt, l_newNumInt
        IF Self:f_items:containsKey_1( l_id )
            l_oldNumStr := String_jcls():newString_1( Self:f_items:get_1( l_id ) )
            l_oldNumInt := Integer_jcls():valueOf_1( l_oldNumStr )
            l_numInt := Integer_jcls():valueOf_1( l_num )
            l_newNumInt := JR_I32( l_oldNumInt:intValue_0() + l_numInt:intValue_0() )
            Self:f_items:put_2( l_id, l_newNumInt:toString_0() )
        ELSE
            Self:f_items:put_2( l_id, l_num )
        ENDIF
    RETURN NIL

    
METHOD removeItem_1(l_id) CLASS Basket
        Self:f_items:remove_1( l_id )
    RETURN NIL

    
METHOD adjustItem_2(l_id, l_num) CLASS Basket
        IF ( Integer_jcls():valueOf_1( l_num ):intValue_0() > 0 )
            Self:f_items:put_2( l_id, l_num )
        ELSE
            Self:f_items:remove_1( l_id )
        ENDIF
    RETURN NIL

    
METHOD getTotalWeight_0() CLASS Basket
   LOCAL l_itemsAndNumberInBasket, l_totalWeight, l_items, l_product, l_weightFloat, l_itemArray, l_size, l_index, jvforN73215
        l_itemsAndNumberInBasket := ::getItems_0()
        l_totalWeight := Money():jinit_Money_0()
        IF ( l_itemsAndNumberInBasket:size_0() > 0 )
            l_items := l_itemsAndNumberInBasket:keySet_0()
            l_product := NIL
            l_weightFloat := NIL
            l_itemArray := l_items:toArray_0()
            l_size := Len( l_itemArray )
            l_index := 0
            jvforN73215 := .T.
            DO WHILE IIF( jvforN73215, ( jvforN73215 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_product := String_jcls():newString_1( l_itemArray[ l_index + 1 ] )
                l_weightFloat := JR_F32( InventoryEntity():jinit_InventoryEntity_0():getWeight_1( l_product ) )
                l_weightFloat := JR_F32( JR_F32( ::getNumberOf_1( l_product ):floatValue_0() * l_weightFloat:floatValue_0() ) )
                l_totalWeight:add_1( l_weightFloat:toString_0() )
            ENDDO
        ENDIF
        RETURN l_totalWeight:toString_0()

    
METHOD getNumberOfItems_0() CLASS Basket
        RETURN Self:f_items:size_0()

    
METHOD getIds_0() CLASS Basket
   LOCAL l_set
        l_set := Self:f_items:keySet_0()
        RETURN l_set

    
METHOD getItems_0() CLASS Basket
        RETURN Self:f_items

    
METHOD getNumberOf_1(l_product) CLASS Basket
   LOCAL l_numStr
        l_numStr := Self:f_items:get_1( l_product )
        RETURN Integer_jcls():valueOf_1( l_numStr )

    
METHOD getSubTotal_0() CLASS Basket
   LOCAL l_itemsAndNumberInBasket, l_subTotal, l_items, l_inventoryEntityFactory, l_inventoryEntity, l_itemArray, l_size, l_index, jvforN74296, l_product, l_itemInterface, l_productTotal
        l_itemsAndNumberInBasket := ::getItems_0()
        l_subTotal := Money():jinit_Money_0()
        IF ( l_itemsAndNumberInBasket:size_0() > 0 )
            l_items := l_itemsAndNumberInBasket:keySet_0()
            l_inventoryEntityFactory := InventoryEntityFactory_jcls():getInstance_0()
            l_inventoryEntity := l_inventoryEntityFactory:getInventoryEntityInstance_0()
            l_itemArray := l_items:toArray_0()
            l_size := Len( l_itemArray )
            l_index := 0
            jvforN74296 := .T.
            DO WHILE IIF( jvforN74296, ( jvforN74296 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_product := String_jcls():newString_1( l_itemArray[ l_index + 1 ] )
                l_itemInterface := l_inventoryEntity:getItem_1( l_product )
                l_productTotal := l_itemInterface:getPrice_0()
                l_productTotal:multiply_1( ::getNumberOf_1( l_product ):intValue_0() )
                l_subTotal:add_1( l_productTotal:toString_0() )
            ENDDO
        ENDIF
        RETURN l_subTotal



