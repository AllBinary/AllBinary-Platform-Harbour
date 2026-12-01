// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics
#include "hbclass.ch"

CREATE CLASS RealTimeStoreFrontStatisticsView INHERIT JObject
   VAR f_storeFrontStatisticsInterface
   VAR f_userRole
   MESSAGE initFields_RealTimeStoreFrontStatisticsView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RealTimeStoreFrontStatisticsView_2 METHOD jm2(l_storeFrontStatisticsInterface, l_userRole)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS RealTimeStoreFrontStatisticsView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RealTimeStoreFrontStatisticsView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RealTimeStoreFrontStatisticsView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RealTimeStoreFrontStatisticsView_jstatics
   RETURN Self

METHOD jm1() CLASS RealTimeStoreFrontStatisticsView
   RealTimeStoreFrontStatisticsView_jcls()
   RETURN Self

METHOD jifaces() CLASS RealTimeStoreFrontStatisticsView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jm2(l_storeFrontStatisticsInterface, l_userRole) CLASS RealTimeStoreFrontStatisticsView
   ::JObject:jinit_JObject_0()
   ::initFields_RealTimeStoreFrontStatisticsView()
        Self:f_storeFrontStatisticsInterface := l_storeFrontStatisticsInterface
        Self:f_userRole := l_userRole
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS RealTimeStoreFrontStatisticsView
   LOCAL l_node, l_storeFrontAdvertisementsStatis_434018dd68, l_storeFrontAdvertisementsStatis_0eb6ac1426, l_storeFrontInventoryStatisticsInterface, l_storeFrontInventoryStatisticsD_e8f2d2c8f4, l_storeFrontOrdersHistoryStatisticsInterface, l_storeFrontOrdersHistoryStatist_1ce3b24bc7, l_storeFrontUsersStatisticsInterface, l_storeFrontUsersStatisticsDomNodeInterface
        l_node := l_document:createElement_1( StoreFrontStatisticsData_jcls():getInstance_0():f_NAME )
        l_storeFrontAdvertisementsStatis_434018dd68 := Self:f_storeFrontStatisticsInterface:getAdvertisements_0()
        l_storeFrontAdvertisementsStatis_0eb6ac1426 := StoreFrontAdvertisementsStatisticsView():jinit_StoreFrontAdvertisementsSt_059cb2989a( l_storeFrontAdvertisementsStatis_434018dd68 )
        l_node:appendChild_1( l_storeFrontAdvertisementsStatis_0eb6ac1426:toXmlNode_1( l_document ) )
        l_storeFrontInventoryStatisticsInterface := Self:f_storeFrontStatisticsInterface:getInventory_0()
        l_storeFrontInventoryStatisticsD_e8f2d2c8f4 := StoreFrontInventoryStatisticsView():jinit_StoreFrontInventoryStatisticsView_1( l_storeFrontInventoryStatisticsInterface )
        l_node:appendChild_1( l_storeFrontInventoryStatisticsD_e8f2d2c8f4:toXmlNode_1( l_document ) )
        l_storeFrontOrdersHistoryStatisticsInterface := Self:f_storeFrontStatisticsInterface:getOrders_0()
        l_storeFrontOrdersHistoryStatist_1ce3b24bc7 := StoreFrontOrdersHistoryStatisticsView():jinit_StoreFrontOrdersHistorySta_ae7df9a097( l_storeFrontOrdersHistoryStatisticsInterface )
        l_node:appendChild_1( l_storeFrontOrdersHistoryStatist_1ce3b24bc7:toXmlNode_1( l_document ) )
        IF ( JR_Eq( Self:f_userRole, UserRoleFactory_jcls():getInstance_0():f_ADMINISTRATOR ) )
            l_storeFrontUsersStatisticsInterface := Self:f_storeFrontStatisticsInterface:getUsers_0()
            l_storeFrontUsersStatisticsDomNodeInterface := StoreFrontUsersStatisticsView():jinit_StoreFrontUsersStatisticsView_1( l_storeFrontUsersStatisticsInterface )
            l_node:appendChild_1( l_storeFrontUsersStatisticsDomNodeInterface:toXmlNode_1( l_document ) )
        ENDIF
        RETURN l_node



