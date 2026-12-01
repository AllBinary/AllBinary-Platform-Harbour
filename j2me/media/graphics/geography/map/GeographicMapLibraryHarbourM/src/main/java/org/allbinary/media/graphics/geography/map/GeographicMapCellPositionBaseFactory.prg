// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPositionBaseFactory INHERIT JObject
   MESSAGE initFields_GeographicMapCellPosi_22fa1e8e5a METHOD jm1()
   MESSAGE jinit_GeographicMapCellPositionBaseFactory_0 METHOD jm2()
   METHOD getInstance_1(l_geographicMapInterface)
ENDCLASS

CREATE CLASS GeographicMapCellPositionBaseFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellPositionBaseFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPositionBaseFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPositionBaseFactory_jstatics
   RETURN Self

METHOD jm1() CLASS GeographicMapCellPositionBaseFactory
   GeographicMapCellPositionBaseFactory_jcls()
   RETURN Self

METHOD jm2() CLASS GeographicMapCellPositionBaseFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GeographicMapCellPosi_22fa1e8e5a()
   RETURN Self

    
METHOD getInstance_1(l_geographicMapInterface) CLASS GeographicMapCellPositionBaseFactory
        RETURN BasicGeographicMapCellPositionFactory():jinit_BasicGeographicMapCellPosi_6199047d90( l_geographicMapInterface )



