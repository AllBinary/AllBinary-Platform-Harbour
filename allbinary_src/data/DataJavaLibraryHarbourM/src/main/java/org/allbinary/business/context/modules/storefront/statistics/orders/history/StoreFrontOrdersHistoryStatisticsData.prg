// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.orders.history
#include "hbclass.ch"

CREATE CLASS StoreFrontOrdersHistoryStatisticsData INHERIT JObject
   VAR f_NAME
   VAR f_NUMBEROFORDERS
   VAR f_SUBTOTAL
   VAR f_SHIPPINGCOST
   VAR f_TAXES
   VAR f_TOTAL
   MESSAGE initFields_StoreFrontOrdersHisto_e57d88b643 METHOD jm1()
   MESSAGE jinit_StoreFrontOrdersHistorySta_ae5ed8285b METHOD jm2()
ENDCLASS

CREATE CLASS StoreFrontOrdersHistoryStatisticsData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StoreFrontOrdersHistoryStatisticsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontOrdersHistoryStatisticsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontOrdersHistoryStatisticsData_jstatics
    ::f_instance := StoreFrontOrdersHistoryStatisticsData():jinit_StoreFrontOrdersHistorySta_ae5ed8285b()
   RETURN Self

METHOD jm1() CLASS StoreFrontOrdersHistoryStatisticsData
   StoreFrontOrdersHistoryStatisticsData_jcls()
    ::f_NAME := e"STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME"
    ::f_NUMBEROFORDERS := e"STOREFRONT_ORDERS_HISTORY_STATIS_ed39133ec0"
    ::f_SUBTOTAL := e"STOREFRONT_ORDERS_HISTORY_STATIS_fa70dc4fed"
    ::f_SHIPPINGCOST := e"STOREFRONT_ORDERS_HISTORY_STATIS_cf0e80ace4"
    ::f_TAXES := e"STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES"
    ::f_TOTAL := e"STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL"
   RETURN Self

    
METHOD getInstance_0() CLASS StoreFrontOrdersHistoryStatisticsData_jstatics
        RETURN StoreFrontOrdersHistoryStatisticsData_jcls():f_instance

    
METHOD jm2() CLASS StoreFrontOrdersHistoryStatisticsData
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontOrdersHisto_e57d88b643()
   RETURN Self



