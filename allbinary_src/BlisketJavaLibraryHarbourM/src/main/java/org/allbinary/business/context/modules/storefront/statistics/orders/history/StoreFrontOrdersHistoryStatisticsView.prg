// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.orders.history
#include "hbclass.ch"

CREATE CLASS StoreFrontOrdersHistoryStatisticsView INHERIT JObject
   VAR f_storeFrontOrdersHistoryStatisticsInterface
   MESSAGE initFields_StoreFrontOrdersHisto_e57d91013e METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_StoreFrontOrdersHistorySta_ae7df9a097 METHOD jm2(l_storeFrontOrdersHistoryStatisticsInterface)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS StoreFrontOrdersHistoryStatisticsView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontOrdersHistoryStatisticsView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontOrdersHistoryStatisticsView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontOrdersHistoryStatisticsView_jstatics
   RETURN Self

METHOD jm1() CLASS StoreFrontOrdersHistoryStatisticsView
   StoreFrontOrdersHistoryStatisticsView_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreFrontOrdersHistoryStatisticsView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jm2(l_storeFrontOrdersHistoryStatisticsInterface) CLASS StoreFrontOrdersHistoryStatisticsView
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontOrdersHisto_e57d91013e()
        Self:f_storeFrontOrdersHistoryStatisticsInterface := l_storeFrontOrdersHistoryStatisticsInterface
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS StoreFrontOrdersHistoryStatisticsView
   LOCAL l_hashMap, l_node
        l_hashMap := Self:f_storeFrontOrdersHistoryStatisticsInterface:toHashMap_0()
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, StoreFrontOrdersHistoryStatisticsData_jcls():getInstance_0():f_NAME, l_hashMap )
        RETURN l_node



