// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics
#include "hbclass.ch"

CREATE CLASS RealTimeStoreFrontStatistics INHERIT JObject
   VAR f_storeFrontAdvertisementsStatis_35a0544e62
   VAR f_storeFrontUsersStatisticsInterface
   VAR f_storeFrontInventoryStatisticsInterface
   VAR f_storeFrontOrderHistoryStatisticsInterface
   MESSAGE initFields_RealTimeStoreFrontStatistics METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RealTimeStoreFrontStatistics_1 METHOD jm2(l_storeFrontInterface)
   METHOD getAdvertisements_0()
   METHOD getUsers_0()
   METHOD getInventory_0()
   METHOD getOrders_0()
ENDCLASS

CREATE CLASS RealTimeStoreFrontStatistics_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RealTimeStoreFrontStatistics_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RealTimeStoreFrontStatistics_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RealTimeStoreFrontStatistics_jstatics
   RETURN Self

METHOD jm1() CLASS RealTimeStoreFrontStatistics
   RealTimeStoreFrontStatistics_jcls()
   RETURN Self

METHOD jifaces() CLASS RealTimeStoreFrontStatistics
   RETURN " StoreFrontStatisticsInterface " + ::JObject:jifaces()

    
METHOD jm2(l_storeFrontInterface) CLASS RealTimeStoreFrontStatistics
   ::JObject:jinit_JObject_0()
   ::initFields_RealTimeStoreFrontStatistics()
        Self:f_storeFrontAdvertisementsStatis_35a0544e62 := StoreFrontAdvertisementsStatistics():jinit_StoreFrontAdvertisementsStatistics_1( l_storeFrontInterface )
        Self:f_storeFrontUsersStatisticsInterface := StoreFrontUsersStatistics():jinit_StoreFrontUsersStatistics_1( l_storeFrontInterface )
        Self:f_storeFrontInventoryStatisticsInterface := StoreFrontInventoryStatistics():jinit_StoreFrontInventoryStatistics_1( l_storeFrontInterface )
        Self:f_storeFrontOrderHistoryStatisticsInterface := StoreFrontOrdersHistoryStatistics():jinit_StoreFrontOrdersHistoryStatistics_1( l_storeFrontInterface )
   RETURN Self

    
METHOD getAdvertisements_0() CLASS RealTimeStoreFrontStatistics
        RETURN Self:f_storeFrontAdvertisementsStatis_35a0544e62

    
METHOD getUsers_0() CLASS RealTimeStoreFrontStatistics
        RETURN Self:f_storeFrontUsersStatisticsInterface

    
METHOD getInventory_0() CLASS RealTimeStoreFrontStatistics
        RETURN Self:f_storeFrontInventoryStatisticsInterface

    
METHOD getOrders_0() CLASS RealTimeStoreFrontStatistics
        RETURN Self:f_storeFrontOrderHistoryStatisticsInterface



