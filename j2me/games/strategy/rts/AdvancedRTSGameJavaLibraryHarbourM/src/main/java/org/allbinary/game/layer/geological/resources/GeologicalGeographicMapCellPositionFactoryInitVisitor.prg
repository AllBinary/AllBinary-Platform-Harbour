// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
#include "hbclass.ch"

CREATE CLASS GeologicalGeographicMapCellPosit_bd3db2b907 INHERIT JObject
   MESSAGE initFields_GeologicalGeographicM_2e41ac83db METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GeologicalGeographicMapCel_273be9c1f3 METHOD jm2()
   METHOD visit_2(l_tiledLayer, l_cellPosition)
ENDCLASS

CREATE CLASS GeologicalGeographicMapCellPosit_bd3db2b907_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeologicalGeographicMapCellPosit_bd3db2b907_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeologicalGeographicMapCellPosit_bd3db2b907_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeologicalGeographicMapCellPosit_bd3db2b907_jstatics
   RETURN Self

METHOD jm1() CLASS GeologicalGeographicMapCellPosit_bd3db2b907
   GeologicalGeographicMapCellPosit_bd3db2b907_jcls()
   RETURN Self

METHOD jifaces() CLASS GeologicalGeographicMapCellPosit_bd3db2b907
   RETURN " GeographicMapCellPositionFactoryInitVisitorInterface " + ::JObject:jifaces()

METHOD jm2() CLASS GeologicalGeographicMapCellPosit_bd3db2b907
   ::JObject:jinit_JObject_0()
   ::initFields_GeologicalGeographicM_2e41ac83db()
   RETURN Self

    
METHOD visit_2(l_tiledLayer, l_cellPosition) CLASS GeologicalGeographicMapCellPosit_bd3db2b907
   LOCAL l_geologicalGeographicMapCellPosition
        l_geologicalGeographicMapCellPosition := (l_cellPosition)
        l_geologicalGeographicMapCellPosition:getGeologicalResource_0():init_0()
    RETURN NIL



