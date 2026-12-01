// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.advertisements
#include "hbclass.ch"

CREATE CLASS StoreFrontAdvertisementsStatistics INHERIT JObject
   MESSAGE initFields_StoreFrontAdvertiseme_0cf6c6092a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_StoreFrontAdvertisementsStatistics_1 METHOD jm2(l_storeFrontInterface)
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD getKey_0()
ENDCLASS

CREATE CLASS StoreFrontAdvertisementsStatistics_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontAdvertisementsStatistics_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontAdvertisementsStatistics_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontAdvertisementsStatistics_jstatics
   RETURN Self

METHOD jm1() CLASS StoreFrontAdvertisementsStatistics
   StoreFrontAdvertisementsStatistics_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreFrontAdvertisementsStatistics
   RETURN " StoreFrontAdvertisementsStatisticsInterface " + ::JObject:jifaces()

    
METHOD jm2(l_storeFrontInterface) CLASS StoreFrontAdvertisementsStatistics
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontAdvertiseme_0cf6c6092a()
   RETURN Self

    
METHOD toHashMap_0() CLASS StoreFrontAdvertisementsStatistics
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        RETURN l_hashMap

    
METHOD toVector_0() CLASS StoreFrontAdvertisementsStatistics
        RETURN NIL

    
METHOD getKey_0() CLASS StoreFrontAdvertisementsStatistics
        RETURN NIL



