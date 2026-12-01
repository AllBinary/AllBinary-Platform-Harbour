// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.inventory
#include "hbclass.ch"

CREATE CLASS StoreFrontInventoryStatistics INHERIT JObject
   VAR f_totalNumberOfItems INIT 0
   VAR f_totalInventorySaleValueMoney
   MESSAGE initFields_StoreFrontInventoryStatistics METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_StoreFrontInventoryStatistics_1 METHOD jm2(l_storeFrontInterface)
   METHOD getNumber_0()
   METHOD getTotal_0()
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD getKey_0()
ENDCLASS

CREATE CLASS StoreFrontInventoryStatistics_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontInventoryStatistics_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontInventoryStatistics_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontInventoryStatistics_jstatics
   RETURN Self

METHOD jm1() CLASS StoreFrontInventoryStatistics
   StoreFrontInventoryStatistics_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreFrontInventoryStatistics
   RETURN " StoreFrontInventoryStatisticsInterface " + ::JObject:jifaces()

    
METHOD jm2(l_storeFrontInterface) CLASS StoreFrontInventoryStatistics
   LOCAL l_inventoryEntityInterface, l_itemVector, l_size, l_index, jvforN69910, l_itemInterface, l_numberInStock, l_itemPriceMoney
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontInventoryStatistics()
        Self:f_totalInventorySaleValueMoney := Money():jinit_Money_0()
        l_inventoryEntityInterface := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0()
        l_itemVector := l_inventoryEntityInterface:getItems_1( l_storeFrontInterface )
        l_size := l_itemVector:size_0()
        l_index := 0
        jvforN69910 := .T.
        DO WHILE IIF( jvforN69910, ( jvforN69910 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_itemInterface := l_itemVector:get_1( l_index )
            l_numberInStock := Integer_jcls():valueOf_1( l_itemInterface:getNumber_0() ):intValue_0()
            Self:f_totalNumberOfItems := JR_I64( Self:f_totalNumberOfItems + l_numberInStock )
            l_itemPriceMoney := l_itemInterface:getPrice_0()
            l_itemPriceMoney:multiply_1( l_numberInStock )
            Self:f_totalInventorySaleValueMoney:add_1( l_itemPriceMoney:toString_0() )
        ENDDO
   RETURN Self

    
METHOD getNumber_0() CLASS StoreFrontInventoryStatistics
        RETURN Self:f_totalNumberOfItems

    
METHOD getTotal_0() CLASS StoreFrontInventoryStatistics
        RETURN Self:f_totalInventorySaleValueMoney

    
METHOD toHashMap_0() CLASS StoreFrontInventoryStatistics
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( StoreFrontInventoryStatisticsData_jcls():getInstance_0():f_NUMBEROFITEMS, ::getNumber_0():toString_0() )
        l_hashMap:put_2( StoreFrontInventoryStatisticsData_jcls():getInstance_0():f_TOTALVALUE, ::getTotal_0():toString_0() )
        RETURN l_hashMap

    
METHOD toVector_0() CLASS StoreFrontInventoryStatistics
        RETURN NIL

    
METHOD getKey_0() CLASS StoreFrontInventoryStatistics
        RETURN NIL



