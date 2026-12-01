// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.orders
#include "hbclass.ch"

CREATE CLASS StoreFrontOrdersStatisticsData INHERIT JObject
   VAR f_NAME
   MESSAGE initFields_StoreFrontOrdersStatisticsData METHOD jm1()
   MESSAGE jinit_StoreFrontOrdersStatisticsData_0 METHOD jm2()
ENDCLASS

CREATE CLASS StoreFrontOrdersStatisticsData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StoreFrontOrdersStatisticsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontOrdersStatisticsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontOrdersStatisticsData_jstatics
    ::f_instance := StoreFrontOrdersStatisticsData():jinit_StoreFrontOrdersStatisticsData_0()
   RETURN Self

METHOD jm1() CLASS StoreFrontOrdersStatisticsData
   StoreFrontOrdersStatisticsData_jcls()
    ::f_NAME := e"STOREFRONT_ORDERS_STATISTICS_NAME"
   RETURN Self

    
METHOD getInstance_0() CLASS StoreFrontOrdersStatisticsData_jstatics
        RETURN StoreFrontOrdersStatisticsData_jcls():f_instance

    
METHOD jm2() CLASS StoreFrontOrdersStatisticsData
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontOrdersStatisticsData()
   RETURN Self



