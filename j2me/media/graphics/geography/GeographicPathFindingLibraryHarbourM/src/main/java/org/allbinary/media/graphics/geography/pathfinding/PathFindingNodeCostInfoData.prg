// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFindingNodeCostInfoData INHERIT JObject
   VAR f_MAX_TOTAL_COST INIT 0
   VAR f_MAX_NODE_COST INIT 0
   MESSAGE initFields_PathFindingNodeCostInfoData METHOD jm1()
   METHOD jinit_PathFindingNodeCostInfoData_0()
ENDCLASS

CREATE CLASS PathFindingNodeCostInfoData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PathFindingNodeCostInfoData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingNodeCostInfoData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingNodeCostInfoData_jstatics
    ::f_instance := PathFindingNodeCostInfoData():jinit_PathFindingNodeCostInfoData_0()
   RETURN Self

METHOD jm1() CLASS PathFindingNodeCostInfoData
   PathFindingNodeCostInfoData_jcls()
    ::f_MAX_TOTAL_COST := Integer_jcls():f_MAX_VALUE
    ::f_MAX_NODE_COST := JR_IDiv( Integer_jcls():f_MAX_VALUE, 10000 )
   RETURN Self

    
METHOD getInstance_0() CLASS PathFindingNodeCostInfoData_jstatics
        RETURN PathFindingNodeCostInfoData_jcls():f_instance

    
METHOD jinit_PathFindingNodeCostInfoData_0() CLASS PathFindingNodeCostInfoData
   ::JObject:jinit_JObject_0()
   ::initFields_PathFindingNodeCostInfoData()
   RETURN Self



