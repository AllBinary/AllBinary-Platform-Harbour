// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFindingNodeCostInfoFactory INHERIT PathFindingNodeCostInfoFactoryBase
   MESSAGE initFields_PathFindingNodeCostInfoFactory METHOD jm1()
   MESSAGE jinit_PathFindingNodeCostInfoFactory_1 METHOD jm2(l_max)
   METHOD create_5(l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd)
   METHOD getTotalCost_3(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition)
ENDCLASS

CREATE CLASS PathFindingNodeCostInfoFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathFindingNodeCostInfoFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingNodeCostInfoFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingNodeCostInfoFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PathFindingNodeCostInfoFactory
   PathFindingNodeCostInfoFactory_jcls()
   RETURN Self

    
METHOD jm2(l_max) CLASS PathFindingNodeCostInfoFactory
   ::PathFindingNodeCostInfoFactoryBase:jinit_PathFindingNodeCostInfoFactoryBase_0()
   ::initFields_PathFindingNodeCostInfoFactory()
   RETURN Self

    
METHOD create_5(l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd) CLASS PathFindingNodeCostInfoFactory
    RETURN NIL

    
METHOD getTotalCost_3(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition) CLASS PathFindingNodeCostInfoFactory
   LOCAL l_geographicMapCellType, l_geographicMapCellType2, l_raceTrackGeographicMapCellType, l_raceTrackGeographicMapCellType2
        l_geographicMapCellType := l_geographicMapInterface:getCellTypeAt_1( l_comingFromGeographicMapCellPosition )
        l_geographicMapCellType2 := l_geographicMapInterface:getCellTypeAt_1( l_geographicMapCellPosition )
        l_raceTrackGeographicMapCellType := l_geographicMapCellType
        l_raceTrackGeographicMapCellType2 := l_geographicMapCellType2
        RETURN JR_I64( l_raceTrackGeographicMapCellType:getTravelCost_0() + l_raceTrackGeographicMapCellType2:getTravelCost_0() )



