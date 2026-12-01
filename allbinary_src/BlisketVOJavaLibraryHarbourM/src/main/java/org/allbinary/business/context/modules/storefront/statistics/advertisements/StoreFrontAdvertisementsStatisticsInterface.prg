// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.advertisements
#include "hbclass.ch"

CREATE CLASS StoreFrontAdvertisementsStatisticsInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_StoreFrontAdvertisementsSt_7ccf02e107 METHOD jm1()
ENDCLASS

CREATE CLASS StoreFrontAdvertisementsStatisticsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontAdvertisementsStatisticsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontAdvertisementsStatisticsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontAdvertisementsStatisticsInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS StoreFrontAdvertisementsStatisticsInterface
   RETURN " TableMappingInterface " + ::JObject:jifaces()

METHOD jm1() CLASS StoreFrontAdvertisementsStatisticsInterface
   RETURN Self



