// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.users
#include "hbclass.ch"

CREATE CLASS StoreFrontUsersStatisticsView INHERIT JObject
   VAR f_storeFrontUsersStatisticsInterface
   MESSAGE initFields_StoreFrontUsersStatisticsView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_StoreFrontUsersStatisticsView_1 METHOD jm2(l_storeFrontUsersStatisticsInterface)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS StoreFrontUsersStatisticsView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontUsersStatisticsView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontUsersStatisticsView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontUsersStatisticsView_jstatics
   RETURN Self

METHOD jm1() CLASS StoreFrontUsersStatisticsView
   StoreFrontUsersStatisticsView_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreFrontUsersStatisticsView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jm2(l_storeFrontUsersStatisticsInterface) CLASS StoreFrontUsersStatisticsView
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontUsersStatisticsView()
        Self:f_storeFrontUsersStatisticsInterface := l_storeFrontUsersStatisticsInterface
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS StoreFrontUsersStatisticsView
   LOCAL l_hashMap, l_node
        l_hashMap := Self:f_storeFrontUsersStatisticsInterface:toHashMap_0()
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, StoreFrontUsersStatisticsData_jcls():getInstance_0():f_NAME, l_hashMap )
        RETURN l_node



