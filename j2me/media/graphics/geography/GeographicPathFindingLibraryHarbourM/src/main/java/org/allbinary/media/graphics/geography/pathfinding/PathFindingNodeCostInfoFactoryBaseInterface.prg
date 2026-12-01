// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFindingNodeCostInfoFactoryBaseInterface INHERIT JObject
   MESSAGE jinit_PathFindingNodeCostInfoFac_377e7e2ee6 METHOD jm1()
   METHOD create_5(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd)
   METHOD getTotalCost_3(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition)
ENDCLASS

CREATE CLASS PathFindingNodeCostInfoFactoryBaseInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathFindingNodeCostInfoFactoryBaseInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingNodeCostInfoFactoryBaseInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingNodeCostInfoFactoryBaseInterface_jstatics
   RETURN Self

METHOD jm1() CLASS PathFindingNodeCostInfoFactoryBaseInterface
   RETURN Self

    
METHOD create_5(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd) CLASS PathFindingNodeCostInfoFactoryBaseInterface
   Break( JR_AbstractMethod( "create" ) )
   RETURN NIL

    
METHOD getTotalCost_3(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition) CLASS PathFindingNodeCostInfoFactoryBaseInterface
   Break( JR_AbstractMethod( "getTotalCost" ) )
   RETURN NIL



