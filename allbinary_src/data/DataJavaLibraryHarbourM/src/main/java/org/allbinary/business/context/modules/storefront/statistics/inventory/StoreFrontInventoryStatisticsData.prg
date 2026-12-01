// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.inventory
#include "hbclass.ch"

CREATE CLASS StoreFrontInventoryStatisticsData INHERIT JObject
   VAR f_NAME
   VAR f_NUMBEROFITEMS
   VAR f_TOTALVALUE
   MESSAGE initFields_StoreFrontInventoryStatisticsData METHOD jm1()
   MESSAGE jinit_StoreFrontInventoryStatisticsData_0 METHOD jm2()
ENDCLASS

CREATE CLASS StoreFrontInventoryStatisticsData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StoreFrontInventoryStatisticsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontInventoryStatisticsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontInventoryStatisticsData_jstatics
    ::f_instance := StoreFrontInventoryStatisticsData():jinit_StoreFrontInventoryStatisticsData_0()
   RETURN Self

METHOD jm1() CLASS StoreFrontInventoryStatisticsData
   StoreFrontInventoryStatisticsData_jcls()
    ::f_NAME := e"STOREFRONT_INVENTORY_STATISTICS_NAME"
    ::f_NUMBEROFITEMS := e"STOREFRONT_INVENTORY_STATISTICS__3350b19ea7"
    ::f_TOTALVALUE := e"STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE"
   RETURN Self

    
METHOD getInstance_0() CLASS StoreFrontInventoryStatisticsData_jstatics
        RETURN StoreFrontInventoryStatisticsData_jcls():f_instance

    
METHOD jm2() CLASS StoreFrontInventoryStatisticsData
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontInventoryStatisticsData()
   RETURN Self



