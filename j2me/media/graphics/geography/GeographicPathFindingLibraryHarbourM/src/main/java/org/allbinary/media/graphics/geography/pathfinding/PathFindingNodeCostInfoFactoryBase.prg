// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFindingNodeCostInfoFactoryBase INHERIT JObject
   MESSAGE initFields_PathFindingNodeCostIn_75bc70b0ab METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_PathFindingNodeCostInfoFactoryBase_0 METHOD jm2()
   METHOD create_5(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd)
   METHOD getTotalCost_3(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition)
ENDCLASS

CREATE CLASS PathFindingNodeCostInfoFactoryBase_jstatics
   VAR f_NULL_PATH_FINDING_NODE_COST_IN_f894dd4e0c
   METHOD jclinit()
ENDCLASS

FUNCTION PathFindingNodeCostInfoFactoryBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingNodeCostInfoFactoryBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingNodeCostInfoFactoryBase_jstatics
    ::f_NULL_PATH_FINDING_NODE_COST_IN_f894dd4e0c := PathFindingNodeCostInfoFactoryBase():jinit_PathFindingNodeCostInfoFactoryBase_0()
   RETURN Self

METHOD jm1() CLASS PathFindingNodeCostInfoFactoryBase
   PathFindingNodeCostInfoFactoryBase_jcls()
   RETURN Self

METHOD jifaces() CLASS PathFindingNodeCostInfoFactoryBase
   RETURN " PathFindingNodeCostInfoFactoryBaseInterface " + ::JObject:jifaces()

METHOD jm2() CLASS PathFindingNodeCostInfoFactoryBase
   ::JObject:jinit_JObject_0()
   ::initFields_PathFindingNodeCostIn_75bc70b0ab()
   RETURN Self

    
METHOD create_5(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd) CLASS PathFindingNodeCostInfoFactoryBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getTotalCost_3(l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition) CLASS PathFindingNodeCostInfoFactoryBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



