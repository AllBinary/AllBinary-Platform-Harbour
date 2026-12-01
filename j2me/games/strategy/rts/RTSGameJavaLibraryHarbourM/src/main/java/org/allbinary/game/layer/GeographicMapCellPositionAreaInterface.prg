// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPositionAreaInterface INHERIT JObject
   MESSAGE jinit_GeographicMapCellPositionA_7872bac677 METHOD jm1()
   MESSAGE getNextSurroundingGeographicMapC_063f1d48e1 METHOD jm2()
   MESSAGE getOccupyingGeographicMapCellPositionList_0 METHOD jm3()
   MESSAGE getSurroundingGeographicMapCellP_bc9e72174c METHOD jm4()
   METHOD update_1(l_geographicMapInterface)
ENDCLASS

CREATE CLASS GeographicMapCellPositionAreaInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellPositionAreaInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPositionAreaInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPositionAreaInterface_jstatics
   RETURN Self

METHOD jm1() CLASS GeographicMapCellPositionAreaInterface
   RETURN Self

    
METHOD jm2() CLASS GeographicMapCellPositionAreaInterface
   Break( JR_AbstractMethod( "getNextSurroundingGeographicMapCellPosition" ) )
   RETURN NIL

    
METHOD jm3() CLASS GeographicMapCellPositionAreaInterface
   Break( JR_AbstractMethod( "getOccupyingGeographicMapCellPositionList" ) )
   RETURN NIL

    
METHOD jm4() CLASS GeographicMapCellPositionAreaInterface
   Break( JR_AbstractMethod( "getSurroundingGeographicMapCellPositionList" ) )
   RETURN NIL

    
METHOD update_1(l_geographicMapInterface) CLASS GeographicMapCellPositionAreaInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



