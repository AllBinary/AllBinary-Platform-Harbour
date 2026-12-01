// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront.statistics.inventory
#include "hbclass.ch"

CREATE CLASS StoreFrontInventoryStatisticsInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_StoreFrontInventoryStatist_dbaf9682dd METHOD jm1()
   METHOD getNumber_0()
   METHOD getTotal_0()
ENDCLASS

CREATE CLASS StoreFrontInventoryStatisticsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontInventoryStatisticsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontInventoryStatisticsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontInventoryStatisticsInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS StoreFrontInventoryStatisticsInterface
   RETURN " TableMappingInterface " + ::JObject:jifaces()

METHOD jm1() CLASS StoreFrontInventoryStatisticsInterface
   RETURN Self

    
METHOD getNumber_0() CLASS StoreFrontInventoryStatisticsInterface
   Break( JR_AbstractMethod( "getNumber" ) )
   RETURN NIL

    
METHOD getTotal_0() CLASS StoreFrontInventoryStatisticsInterface
   Break( JR_AbstractMethod( "getTotal" ) )
   RETURN NIL



