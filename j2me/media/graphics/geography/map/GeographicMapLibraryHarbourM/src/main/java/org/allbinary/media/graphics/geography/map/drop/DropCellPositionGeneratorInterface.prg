// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.drop
#include "hbclass.ch"

CREATE CLASS DropCellPositionGeneratorInterface INHERIT JObject
   MESSAGE jinit_DropCellPositionGeneratorInterface_0 METHOD jm1()
   METHOD getName_0()
   METHOD update_2(l_allBinaryGameLayerManager, l_geographicMapInterface)
   METHOD processTick_1(l_allBinaryLayerManager)
   METHOD isDropAllowedAt_1(l_geographicMapCellPosition)
ENDCLASS

CREATE CLASS DropCellPositionGeneratorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DropCellPositionGeneratorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DropCellPositionGeneratorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DropCellPositionGeneratorInterface_jstatics
   RETURN Self

METHOD jm1() CLASS DropCellPositionGeneratorInterface
   RETURN Self

    
METHOD getName_0() CLASS DropCellPositionGeneratorInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD update_2(l_allBinaryGameLayerManager, l_geographicMapInterface) CLASS DropCellPositionGeneratorInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS DropCellPositionGeneratorInterface
   Break( JR_AbstractMethod( "processTick" ) )
   RETURN NIL

    
METHOD isDropAllowedAt_1(l_geographicMapCellPosition) CLASS DropCellPositionGeneratorInterface
   Break( JR_AbstractMethod( "isDropAllowedAt" ) )
   RETURN NIL



