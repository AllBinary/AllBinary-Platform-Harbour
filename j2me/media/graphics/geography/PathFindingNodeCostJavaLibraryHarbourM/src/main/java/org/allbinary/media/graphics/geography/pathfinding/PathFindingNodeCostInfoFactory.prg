// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFindingNodeCostInfoFactory INHERIT PathFindingNodeCostInfoFactoryBase
   VAR f_pathFindingNodeCostInfoAdjacencyList
   MESSAGE initFields_PathFindingNodeCostInfoFactory METHOD jm1()
   MESSAGE jinit_PathFindingNodeCostInfoFactory_1 METHOD jm2(l_max)
   METHOD create_5(l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd)
   METHOD getInstance_4(l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd)
   METHOD getInstance_2(l_goingToFromGeographicMapCellPosition, l_geographicMapCellPosition)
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
        Self:f_pathFindingNodeCostInfoAdjacencyList := JR_NewArray2( l_max, l_max, NIL )
   RETURN Self

    
METHOD create_5(l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd) CLASS PathFindingNodeCostInfoFactory
        ::getInstance_4( l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd )
    RETURN NIL

    
METHOD getInstance_4(l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd) CLASS PathFindingNodeCostInfoFactory
   LOCAL l_pathFindingNodeCostInfo
        l_pathFindingNodeCostInfo := ::getInstance_2( l_goingToGeographicMapCellPosition, l_geographicMapCellPosition )
        IF ( l_pathFindingNodeCostInfo == NIL )
            l_pathFindingNodeCostInfo := PathFindingNodeCostInfo():jinit_PathFindingNodeCostInfo_2( l_costFromStart, l_costToEnd )
            l_pathFindingNodeCostInfo:setCalculatedTotalCost_0()
            Self:f_pathFindingNodeCostInfoAdjacencyList[ l_geographicMapCellPosition:getId_0() + 1 ][ l_goingToGeographicMapCellPosition:getId_0() + 1 ] := l_pathFindingNodeCostInfo
        ELSE
            l_pathFindingNodeCostInfo:setCostFromStart_1( l_costFromStart )
            l_pathFindingNodeCostInfo:setCostToEnd_1( l_costToEnd )
            l_pathFindingNodeCostInfo:setCalculatedTotalCost_0()
        ENDIF
        RETURN l_pathFindingNodeCostInfo

    
METHOD getInstance_2(l_goingToFromGeographicMapCellPosition, l_geographicMapCellPosition) CLASS PathFindingNodeCostInfoFactory
        RETURN Self:f_pathFindingNodeCostInfoAdjacencyList[ l_geographicMapCellPosition:getId_0() + 1 ][ l_goingToFromGeographicMapCellPosition:getId_0() + 1 ]

    
METHOD getTotalCost_3(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition) CLASS PathFindingNodeCostInfoFactory
        RETURN ::getInstance_2( l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition ):f_totalCostP



