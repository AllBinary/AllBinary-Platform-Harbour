// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS CurrentGeographicMapCellPositionInterface INHERIT JObject
   MESSAGE jinit_CurrentGeographicMapCellPo_fdf16ea749 METHOD jm1()
   MESSAGE getCurrentGeographicMapCellPosition_0 METHOD jm2()
ENDCLASS

CREATE CLASS CurrentGeographicMapCellPositionInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CurrentGeographicMapCellPositionInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CurrentGeographicMapCellPositionInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CurrentGeographicMapCellPositionInterface_jstatics
   RETURN Self

METHOD jm1() CLASS CurrentGeographicMapCellPositionInterface
   RETURN Self

    
METHOD jm2() CLASS CurrentGeographicMapCellPositionInterface
   Break( JR_AbstractMethod( "getCurrentGeographicMapCellPosition" ) )
   RETURN NIL



