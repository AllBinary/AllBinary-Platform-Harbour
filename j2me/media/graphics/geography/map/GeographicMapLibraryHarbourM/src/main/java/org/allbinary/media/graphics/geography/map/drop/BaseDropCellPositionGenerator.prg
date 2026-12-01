// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.drop
#include "hbclass.ch"

CREATE CLASS BaseDropCellPositionGenerator INHERIT JObject
   MESSAGE initFields_BaseDropCellPositionGenerator METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BaseDropCellPositionGenerator_0 METHOD jm2()
   METHOD getName_0()
   METHOD update_2(l_allBinaryGameLayerManager, l_geographicMapInterface)
   METHOD isDropAllowedAt_1(l_geographicMapCellPosition)
   METHOD processTick_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS BaseDropCellPositionGenerator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseDropCellPositionGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseDropCellPositionGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseDropCellPositionGenerator_jstatics
   RETURN Self

METHOD jm1() CLASS BaseDropCellPositionGenerator
   BaseDropCellPositionGenerator_jcls()
   RETURN Self

METHOD jifaces() CLASS BaseDropCellPositionGenerator
   RETURN " DropCellPositionGeneratorInterface " + ::JObject:jifaces()

METHOD jm2() CLASS BaseDropCellPositionGenerator
   ::JObject:jinit_JObject_0()
   ::initFields_BaseDropCellPositionGenerator()
   RETURN Self

    
METHOD getName_0() CLASS BaseDropCellPositionGenerator
        RETURN JR_GetClass( Self ):getName_0()

    
METHOD update_2(l_allBinaryGameLayerManager, l_geographicMapInterface) CLASS BaseDropCellPositionGenerator
    RETURN NIL

    
METHOD isDropAllowedAt_1(l_geographicMapCellPosition) CLASS BaseDropCellPositionGenerator
        RETURN .T.

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS BaseDropCellPositionGenerator
    RETURN NIL



