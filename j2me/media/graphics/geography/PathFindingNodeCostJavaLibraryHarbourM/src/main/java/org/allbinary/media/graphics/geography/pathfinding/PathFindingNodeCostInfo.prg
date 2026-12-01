// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFindingNodeCostInfo INHERIT JObject
   VAR f_pathFindingNodeCostInfoData
   VAR f_costFromStartP INIT 0
   VAR f_costToEndP INIT 0
   VAR f_totalCostP INIT 0
   METHOD initFields_PathFindingNodeCostInfo()
   METHOD jifaces()
   METHOD jinit_PathFindingNodeCostInfo_2(l_costFromStart, l_costToGoal)
   METHOD setCostToEnd_1(l_costToEnd)
   METHOD setTotalCost_1(l_totalCost)
   METHOD setCalculatedTotalCost_0()
   METHOD setCostFromStart_1(l_cost)
   METHOD addCostFromStart_1(l_cost)
   METHOD compareTo_1(l_pathFindingNodeCostInfo)
   METHOD toString_0()
ENDCLASS

CREATE CLASS PathFindingNodeCostInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathFindingNodeCostInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingNodeCostInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingNodeCostInfo_jstatics
   RETURN Self

METHOD initFields_PathFindingNodeCostInfo() CLASS PathFindingNodeCostInfo
   PathFindingNodeCostInfo_jcls()
    ::f_pathFindingNodeCostInfoData := PathFindingNodeCostInfoData_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS PathFindingNodeCostInfo
   RETURN " Comparable " + ::JObject:jifaces()

    
METHOD jinit_PathFindingNodeCostInfo_2(l_costFromStart, l_costToGoal) CLASS PathFindingNodeCostInfo
   ::JObject:jinit_JObject_0()
   ::initFields_PathFindingNodeCostInfo()
        Self:f_costFromStartP := l_costFromStart
        Self:f_costToEndP := l_costToGoal
        ::setCalculatedTotalCost_0()
   RETURN Self

    
METHOD setCostToEnd_1(l_costToEnd) CLASS PathFindingNodeCostInfo
        Self:f_costToEndP := l_costToEnd
    RETURN NIL

    
METHOD setTotalCost_1(l_totalCost) CLASS PathFindingNodeCostInfo
        Self:f_totalCostP := l_totalCost
    RETURN NIL

    
METHOD setCalculatedTotalCost_0() CLASS PathFindingNodeCostInfo
        Self:f_totalCostP := JR_I64( Self:f_costFromStartP + Self:f_costToEndP )
        IF ( Self:f_totalCostP > Self:f_pathFindingNodeCostInfoData:f_MAX_NODE_COST )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Max Cost Exceeded" ) ) )
        ENDIF
    RETURN NIL

    
METHOD setCostFromStart_1(l_cost) CLASS PathFindingNodeCostInfo
        Self:f_costFromStartP := l_cost
    RETURN NIL

    
METHOD addCostFromStart_1(l_cost) CLASS PathFindingNodeCostInfo
        Self:f_costFromStartP := JR_I64( Self:f_costFromStartP + l_cost )
    RETURN NIL

    
METHOD compareTo_1(l_pathFindingNodeCostInfo) CLASS PathFindingNodeCostInfo
        IF ( Self:f_totalCostP < l_pathFindingNodeCostInfo:f_totalCostP )
            RETURN JR_I32( - ( 1 ) )
        ELSEIF ( Self:f_totalCostP > l_pathFindingNodeCostInfo:f_totalCostP )
            RETURN 1
        ENDIF
        RETURN 0

    
METHOD toString_0() CLASS PathFindingNodeCostInfo
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( JR_GetClass( Self ):getName_0() )
        l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_COLON_SEP )
        l_stringBuffer:append_1( e"CostFromStart: " )
        l_stringBuffer:appendlong_1( Self:f_costFromStartP )
        l_stringBuffer:append_1( e" CostToEnd: " )
        l_stringBuffer:appendlong_1( Self:f_costToEndP )
        l_stringBuffer:append_1( e" TotalCost: " )
        l_stringBuffer:appendlong_1( Self:f_totalCostP )
        RETURN l_stringBuffer:toString_0()



