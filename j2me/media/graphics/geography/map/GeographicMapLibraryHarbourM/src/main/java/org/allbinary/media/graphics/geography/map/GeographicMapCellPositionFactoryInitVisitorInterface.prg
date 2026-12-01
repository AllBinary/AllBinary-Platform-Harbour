// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPositionFactory_e3a828f67a INHERIT JObject
   MESSAGE jinit_GeographicMapCellPositionF_1425e65d50 METHOD jm1()
   METHOD visit_2(l_tiledLayer, l_cellPosition)
ENDCLASS

CREATE CLASS GeographicMapCellPositionFactory_e3a828f67a_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellPositionFactory_e3a828f67a_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPositionFactory_e3a828f67a_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPositionFactory_e3a828f67a_jstatics
   RETURN Self

METHOD jm1() CLASS GeographicMapCellPositionFactory_e3a828f67a
   RETURN Self

    
METHOD visit_2(l_tiledLayer, l_cellPosition) CLASS GeographicMapCellPositionFactory_e3a828f67a
   Break( JR_AbstractMethod( "visit" ) )
   RETURN NIL



