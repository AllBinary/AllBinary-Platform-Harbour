// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.orders.history
#include "hbclass.ch"

CREATE CLASS StoreFrontOrdersHistoryStatisticsInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_StoreFrontOrdersHistorySta_6e43c24f2a METHOD jm1()
   METHOD getNumberOfOrders_0()
   METHOD getSubTotal_0()
   METHOD getShippingCost_0()
   METHOD getTaxes_0()
   METHOD getTotal_0()
ENDCLASS

CREATE CLASS StoreFrontOrdersHistoryStatisticsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontOrdersHistoryStatisticsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontOrdersHistoryStatisticsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontOrdersHistoryStatisticsInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS StoreFrontOrdersHistoryStatisticsInterface
   RETURN " TableMappingInterface " + ::JObject:jifaces()

METHOD jm1() CLASS StoreFrontOrdersHistoryStatisticsInterface
   RETURN Self

    
METHOD getNumberOfOrders_0() CLASS StoreFrontOrdersHistoryStatisticsInterface
   Break( JR_AbstractMethod( "getNumberOfOrders" ) )
   RETURN NIL

    
METHOD getSubTotal_0() CLASS StoreFrontOrdersHistoryStatisticsInterface
   Break( JR_AbstractMethod( "getSubTotal" ) )
   RETURN NIL

    
METHOD getShippingCost_0() CLASS StoreFrontOrdersHistoryStatisticsInterface
   Break( JR_AbstractMethod( "getShippingCost" ) )
   RETURN NIL

    
METHOD getTaxes_0() CLASS StoreFrontOrdersHistoryStatisticsInterface
   Break( JR_AbstractMethod( "getTaxes" ) )
   RETURN NIL

    
METHOD getTotal_0() CLASS StoreFrontOrdersHistoryStatisticsInterface
   Break( JR_AbstractMethod( "getTotal" ) )
   RETURN NIL



