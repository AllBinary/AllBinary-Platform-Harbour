// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.advertisements
#include "hbclass.ch"

CREATE CLASS StoreFrontAdvertisementsStatisticsView INHERIT JObject
   VAR f_storeFrontAdvertisementsStatis_35a0544e62
   MESSAGE initFields_StoreFrontAdvertiseme_88a51212ef METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_StoreFrontAdvertisementsSt_059cb2989a METHOD jm2(l_storeFrontAdvertisementsStatis_434018dd68)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS StoreFrontAdvertisementsStatisticsView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontAdvertisementsStatisticsView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontAdvertisementsStatisticsView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontAdvertisementsStatisticsView_jstatics
   RETURN Self

METHOD jm1() CLASS StoreFrontAdvertisementsStatisticsView
   StoreFrontAdvertisementsStatisticsView_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreFrontAdvertisementsStatisticsView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jm2(l_storeFrontAdvertisementsStatis_434018dd68) CLASS StoreFrontAdvertisementsStatisticsView
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontAdvertiseme_88a51212ef()
        Self:f_storeFrontAdvertisementsStatis_35a0544e62 := l_storeFrontAdvertisementsStatis_434018dd68
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS StoreFrontAdvertisementsStatisticsView
   LOCAL l_hashMap, l_node
        l_hashMap := Self:f_storeFrontAdvertisementsStatis_35a0544e62:toHashMap_0()
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, StoreFrontAdvertisementsStatisticsData_jcls():getInstance_0():f_NAME, l_hashMap )
        RETURN l_node



