// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFindingNodeCost INHERIT PathFindingNode
   VAR f_commonSeps
   VAR f_pathFindingNodeCostInfoP
   METHOD initFields_PathFindingNodeCost()
   METHOD jifaces()
   METHOD jinit_PathFindingNodeCost_3(l_parent, l_geographicMapCellPosition, l_pathFindingNodeCostInfo)
   METHOD getPathFindingNodeCostInfo_0()
   METHOD setPathFindingNodeCostInfo_1(l_pathFindingNodeCostInfo)
   METHOD compareTo_1(l_pathFindingNodeCost)
   METHOD toString_0()
ENDCLASS

CREATE CLASS PathFindingNodeCost_jstatics
   VAR f_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY
   METHOD jclinit()
ENDCLASS

FUNCTION PathFindingNodeCost_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingNodeCost_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingNodeCost_jstatics
    ::f_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY := JR_NewArray2( 0, 0, NIL )
   RETURN Self

METHOD initFields_PathFindingNodeCost() CLASS PathFindingNodeCost
   PathFindingNodeCost_jcls()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS PathFindingNodeCost
   RETURN " Comparable " + ::PathFindingNode:jifaces()

    
METHOD jinit_PathFindingNodeCost_3(l_parent, l_geographicMapCellPosition, l_pathFindingNodeCostInfo) CLASS PathFindingNodeCost
        ::PathFindingNode:jinit_PathFindingNode_2( l_parent, l_geographicMapCellPosition )
        ::initFields_PathFindingNodeCost()
        Self:f_pathFindingNodeCostInfoP := l_pathFindingNodeCostInfo
        IF ( Self:f_geographicMapCellPosition == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No GeographicMapCellPosition" ) ) )
        ENDIF
        IF ( ::getPathFindingNodeCostInfo_0() == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No PathFindingNodeCostInfo" ) ) )
        ENDIF
   RETURN Self

    
METHOD getPathFindingNodeCostInfo_0() CLASS PathFindingNodeCost
        RETURN Self:f_pathFindingNodeCostInfoP

    
METHOD setPathFindingNodeCostInfo_1(l_pathFindingNodeCostInfo) CLASS PathFindingNodeCost
        Self:f_pathFindingNodeCostInfoP := l_pathFindingNodeCostInfo
    RETURN NIL

    
METHOD compareTo_1(l_pathFindingNodeCost) CLASS PathFindingNodeCost
        RETURN Self:f_pathFindingNodeCostInfoP:compareTo_1( l_pathFindingNodeCost:f_pathFindingNodeCostInfoP )

    
METHOD toString_0() CLASS PathFindingNodeCost
   LOCAL l_stringBuffer, l_pathFindingNode
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( JR_GetClass( Self ):getName_0() )
        l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_COLON_SEP )
        l_stringBuffer:append_1( ::getPathFindingNodeCostInfo_0():toString_0() )
        l_stringBuffer:append_1( e" Path: " )
        l_stringBuffer:append_1( Self:f_geographicMapCellPosition:toString_0() )
        l_pathFindingNode := Self:f_parent
        DO WHILE ( l_pathFindingNode != NIL )
            l_stringBuffer:append_1( l_pathFindingNode:f_geographicMapCellPosition:toString_0() )
            l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
            l_pathFindingNode := l_pathFindingNode:f_parent
        ENDDO
        RETURN l_stringBuffer:toString_0()



