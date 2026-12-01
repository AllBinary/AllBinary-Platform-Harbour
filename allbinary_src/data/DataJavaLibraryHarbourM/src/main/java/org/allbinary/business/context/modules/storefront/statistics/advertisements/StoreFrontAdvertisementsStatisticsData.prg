// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.advertisements
#include "hbclass.ch"

CREATE CLASS StoreFrontAdvertisementsStatisticsData INHERIT JObject
   VAR f_NAME
   MESSAGE initFields_StoreFrontAdvertiseme_88a509c7f4 METHOD jm1()
   MESSAGE jinit_StoreFrontAdvertisementsSt_057d91205e METHOD jm2()
ENDCLASS

CREATE CLASS StoreFrontAdvertisementsStatisticsData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StoreFrontAdvertisementsStatisticsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontAdvertisementsStatisticsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontAdvertisementsStatisticsData_jstatics
    ::f_instance := StoreFrontAdvertisementsStatisticsData():jinit_StoreFrontAdvertisementsSt_057d91205e()
   RETURN Self

METHOD jm1() CLASS StoreFrontAdvertisementsStatisticsData
   StoreFrontAdvertisementsStatisticsData_jcls()
    ::f_NAME := e"STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME"
   RETURN Self

    
METHOD getInstance_0() CLASS StoreFrontAdvertisementsStatisticsData_jstatics
        RETURN StoreFrontAdvertisementsStatisticsData_jcls():f_instance

    
METHOD jm2() CLASS StoreFrontAdvertisementsStatisticsData
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontAdvertiseme_88a509c7f4()
   RETURN Self



