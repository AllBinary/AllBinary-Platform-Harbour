// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.orders.history
#include "hbclass.ch"

CREATE CLASS StoreFrontOrdersHistoryStatistics INHERIT JObject
   VAR f_numberOfOrdersLong
   VAR f_subTotalMoney
   VAR f_shippingCostMoney
   VAR f_taxesMoney
   VAR f_totalMoney
   MESSAGE initFields_StoreFrontOrdersHistoryStatistics METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_StoreFrontOrdersHistoryStatistics_1 METHOD jm2(l_storeFrontInterface)
   METHOD getNumberOfOrders_0()
   METHOD getSubTotal_0()
   METHOD getShippingCost_0()
   METHOD getTaxes_0()
   METHOD getTotal_0()
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD getKey_0()
ENDCLASS

CREATE CLASS StoreFrontOrdersHistoryStatistics_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontOrdersHistoryStatistics_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontOrdersHistoryStatistics_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontOrdersHistoryStatistics_jstatics
   RETURN Self

METHOD jm1() CLASS StoreFrontOrdersHistoryStatistics
   StoreFrontOrdersHistoryStatistics_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreFrontOrdersHistoryStatistics
   RETURN " StoreFrontOrdersHistoryStatisticsInterface " + ::JObject:jifaces()

    
METHOD jm2(l_storeFrontInterface) CLASS StoreFrontOrdersHistoryStatistics
   LOCAL l_orderHistoryEntityInterface, l_orderHistoryInterfaceVector, l_numberOfOrders, l_orderHistoryInterface, l_size, l_index, jvforN71046
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontOrdersHistoryStatistics()
        Self:f_subTotalMoney := Money():jinit_Money_0()
        Self:f_shippingCostMoney := Money():jinit_Money_0()
        Self:f_taxesMoney := Money():jinit_Money_0()
        Self:f_totalMoney := Money():jinit_Money_0()
        l_orderHistoryEntityInterface := OrderHistoryEntityFactory_jcls():getInstance_0()
        l_orderHistoryInterfaceVector := l_orderHistoryEntityInterface:getStoreOrders_1( l_storeFrontInterface )
        l_numberOfOrders := 0
        l_orderHistoryInterface := NIL
        l_size := l_orderHistoryInterfaceVector:size_0()
        l_index := 0
        jvforN71046 := .T.
        DO WHILE IIF( jvforN71046, ( jvforN71046 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_orderHistoryInterface := l_orderHistoryInterfaceVector:get_1( l_index )
            l_numberOfOrders := JR_I64( l_numberOfOrders + 1 )
            Self:f_subTotalMoney:add_1( l_orderHistoryInterface:getSubTotal_0() )
            Self:f_shippingCostMoney:add_1( l_orderHistoryInterface:getShippingCost_0() )
            Self:f_taxesMoney:add_1( l_orderHistoryInterface:getTaxes_0() )
            Self:f_totalMoney:add_1( l_orderHistoryInterface:getTotal_0() )
        ENDDO
        Self:f_numberOfOrdersLong := l_numberOfOrders
   RETURN Self

    
METHOD getNumberOfOrders_0() CLASS StoreFrontOrdersHistoryStatistics
        RETURN Self:f_numberOfOrdersLong

    
METHOD getSubTotal_0() CLASS StoreFrontOrdersHistoryStatistics
        RETURN Self:f_subTotalMoney

    
METHOD getShippingCost_0() CLASS StoreFrontOrdersHistoryStatistics
        RETURN Self:f_shippingCostMoney

    
METHOD getTaxes_0() CLASS StoreFrontOrdersHistoryStatistics
        RETURN Self:f_taxesMoney

    
METHOD getTotal_0() CLASS StoreFrontOrdersHistoryStatistics
        RETURN Self:f_totalMoney

    
METHOD toHashMap_0() CLASS StoreFrontOrdersHistoryStatistics
   LOCAL l_hashMap, l_storeFrontOrdersHistoryStatisticsData
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_storeFrontOrdersHistoryStatisticsData := StoreFrontOrdersHistoryStatisticsData_jcls():getInstance_0()
        l_hashMap:put_2( l_storeFrontOrdersHistoryStatisticsData:f_NUMBEROFORDERS, ::getNumberOfOrders_0():toString_0() )
        l_hashMap:put_2( l_storeFrontOrdersHistoryStatisticsData:f_SUBTOTAL, ::getSubTotal_0():toString_0() )
        l_hashMap:put_2( l_storeFrontOrdersHistoryStatisticsData:f_SHIPPINGCOST, ::getShippingCost_0():toString_0() )
        l_hashMap:put_2( l_storeFrontOrdersHistoryStatisticsData:f_TAXES, ::getTaxes_0():toString_0() )
        l_hashMap:put_2( l_storeFrontOrdersHistoryStatisticsData:f_TOTAL, ::getTotal_0():toString_0() )
        RETURN l_hashMap

    
METHOD toVector_0() CLASS StoreFrontOrdersHistoryStatistics
        RETURN NIL

    
METHOD getKey_0() CLASS StoreFrontOrdersHistoryStatistics
        RETURN NIL



