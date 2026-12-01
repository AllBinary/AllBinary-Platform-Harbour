// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics
#include "hbclass.ch"

CREATE CLASS StoreFrontStatisticsData INHERIT JObject
   VAR f_NAME
   METHOD initFields_StoreFrontStatisticsData()
   METHOD jinit_StoreFrontStatisticsData_0()
ENDCLASS

CREATE CLASS StoreFrontStatisticsData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StoreFrontStatisticsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontStatisticsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontStatisticsData_jstatics
    ::f_instance := StoreFrontStatisticsData():jinit_StoreFrontStatisticsData_0()
   RETURN Self

METHOD initFields_StoreFrontStatisticsData() CLASS StoreFrontStatisticsData
   StoreFrontStatisticsData_jcls()
    ::f_NAME := e"STOREFRONT_STATISTICS_NAME"
   RETURN Self

    
METHOD getInstance_0() CLASS StoreFrontStatisticsData_jstatics
        RETURN StoreFrontStatisticsData_jcls():f_instance

    
METHOD jinit_StoreFrontStatisticsData_0() CLASS StoreFrontStatisticsData
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontStatisticsData()
   RETURN Self



