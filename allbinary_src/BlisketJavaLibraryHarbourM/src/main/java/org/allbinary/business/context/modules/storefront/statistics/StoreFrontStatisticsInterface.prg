// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics
#include "hbclass.ch"

CREATE CLASS StoreFrontStatisticsInterface INHERIT JObject
   MESSAGE jinit_StoreFrontStatisticsInterface_0 METHOD jm1()
   METHOD getAdvertisements_0()
   METHOD getUsers_0()
   METHOD getInventory_0()
   METHOD getOrders_0()
ENDCLASS

CREATE CLASS StoreFrontStatisticsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontStatisticsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontStatisticsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontStatisticsInterface_jstatics
   RETURN Self

METHOD jm1() CLASS StoreFrontStatisticsInterface
   RETURN Self

    
METHOD getAdvertisements_0() CLASS StoreFrontStatisticsInterface
   Break( JR_AbstractMethod( "getAdvertisements" ) )
   RETURN NIL

    
METHOD getUsers_0() CLASS StoreFrontStatisticsInterface
   Break( JR_AbstractMethod( "getUsers" ) )
   RETURN NIL

    
METHOD getInventory_0() CLASS StoreFrontStatisticsInterface
   Break( JR_AbstractMethod( "getInventory" ) )
   RETURN NIL

    
METHOD getOrders_0() CLASS StoreFrontStatisticsInterface
   Break( JR_AbstractMethod( "getOrders" ) )
   RETURN NIL



