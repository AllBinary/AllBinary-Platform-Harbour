// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFindingNodeCostInfoFactoryInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_PathFindingNodeCostInfoFac_dd6f8238f7 METHOD jm1()
   METHOD getInstance_4(l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd)
   METHOD getInstance_2(l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition)
   METHOD getTotalCost_2(l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition)
ENDCLASS

CREATE CLASS PathFindingNodeCostInfoFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathFindingNodeCostInfoFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingNodeCostInfoFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingNodeCostInfoFactoryInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS PathFindingNodeCostInfoFactoryInterface
   RETURN " PathFindingNodeCostInfoFactoryBaseInterface " + ::JObject:jifaces()

METHOD jm1() CLASS PathFindingNodeCostInfoFactoryInterface
   RETURN Self

    
METHOD getInstance_4(l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd) CLASS PathFindingNodeCostInfoFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL

    
METHOD getInstance_2(l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition) CLASS PathFindingNodeCostInfoFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL

    
METHOD getTotalCost_2(l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition) CLASS PathFindingNodeCostInfoFactoryInterface
   Break( JR_AbstractMethod( "getTotalCost" ) )
   RETURN NIL



