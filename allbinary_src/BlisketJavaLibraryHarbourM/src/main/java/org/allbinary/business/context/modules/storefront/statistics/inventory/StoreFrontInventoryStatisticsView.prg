// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.inventory
#include "hbclass.ch"

CREATE CLASS StoreFrontInventoryStatisticsView INHERIT JObject
   VAR f_storeFrontInventoryStatisticsInterface
   MESSAGE initFields_StoreFrontInventoryStatisticsView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_StoreFrontInventoryStatisticsView_1 METHOD jm2(l_storeFrontInventoryStatisticsInterface)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS StoreFrontInventoryStatisticsView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontInventoryStatisticsView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontInventoryStatisticsView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontInventoryStatisticsView_jstatics
   RETURN Self

METHOD jm1() CLASS StoreFrontInventoryStatisticsView
   StoreFrontInventoryStatisticsView_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreFrontInventoryStatisticsView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jm2(l_storeFrontInventoryStatisticsInterface) CLASS StoreFrontInventoryStatisticsView
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontInventoryStatisticsView()
        Self:f_storeFrontInventoryStatisticsInterface := l_storeFrontInventoryStatisticsInterface
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS StoreFrontInventoryStatisticsView
   LOCAL l_hashMap, l_node
        l_hashMap := Self:f_storeFrontInventoryStatisticsInterface:toHashMap_0()
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, StoreFrontInventoryStatisticsData_jcls():getInstance_0():f_NAME, l_hashMap )
        RETURN l_node



