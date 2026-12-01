// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathFindingInfo INHERIT JObject
   VAR f_pathFinder
   VAR f_startPathFindingNodeList
   VAR f_endPathFindingNodeList
   VAR f_pathFindingNodeCostInfoFactoryInterface
   METHOD initFields_PathFindingInfo()
   METHOD jifaces()
   METHOD jinit_PathFindingInfo_3(l_pathFindingNodeCostInfoFactoryInterface, l_startPathFindingNodeList, l_endPathFindingNodeList)
   METHOD getStartPathFindingNodeList_0()
   METHOD getEndPathFindingNodeList_0()
   METHOD getPathFinder_0()
   METHOD addStartPathFindingNode_1(l_startPathFindingNode)
   METHOD addEndPathFindingNode_1(l_endPathFindingNode)
   METHOD setPathFinder_1(l_pathFinder)
   METHOD getPathFindingNodeCostInfoFactoryInterface_0()
ENDCLASS

CREATE CLASS PathFindingInfo_jstatics
   VAR f_NULL_PATH_FINDING_INFO
   METHOD jclinit()
ENDCLASS

FUNCTION PathFindingInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingInfo_jstatics
    ::f_NULL_PATH_FINDING_INFO := PathFindingInfo():jinit_PathFindingInfo_3( PathFindingNodeCostInfoFactoryBase_jcls():f_NULL_PATH_FINDING_NODE_COST_IN_f894dd4e0c, BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0(), BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0() )
   RETURN Self

METHOD initFields_PathFindingInfo() CLASS PathFindingInfo
   PathFindingInfo_jcls()
    ::f_pathFinder := GeographicPathFinderBase_jcls():f_NULL_GEOGRAPHIC_PATH_FINDER_BASE
   RETURN Self

METHOD jifaces() CLASS PathFindingInfo
   RETURN " PathFindingInfoInterface " + ::JObject:jifaces()

    
METHOD jinit_PathFindingInfo_3(l_pathFindingNodeCostInfoFactoryInterface, l_startPathFindingNodeList, l_endPathFindingNodeList) CLASS PathFindingInfo
   ::JObject:jinit_JObject_0()
   ::initFields_PathFindingInfo()
        Self:f_pathFindingNodeCostInfoFactoryInterface := l_pathFindingNodeCostInfoFactoryInterface
        Self:f_startPathFindingNodeList := l_startPathFindingNodeList
        Self:f_endPathFindingNodeList := l_endPathFindingNodeList
   RETURN Self

    
METHOD getStartPathFindingNodeList_0() CLASS PathFindingInfo
        RETURN Self:f_startPathFindingNodeList

    
METHOD getEndPathFindingNodeList_0() CLASS PathFindingInfo
        RETURN Self:f_endPathFindingNodeList

    
METHOD getPathFinder_0() CLASS PathFindingInfo
        RETURN Self:f_pathFinder

    
METHOD addStartPathFindingNode_1(l_startPathFindingNode) CLASS PathFindingInfo
        Self:f_startPathFindingNodeList:add_1( l_startPathFindingNode )
    RETURN NIL

    
METHOD addEndPathFindingNode_1(l_endPathFindingNode) CLASS PathFindingInfo
        Self:f_endPathFindingNodeList:add_1( l_endPathFindingNode )
    RETURN NIL

    
METHOD setPathFinder_1(l_pathFinder) CLASS PathFindingInfo
        Self:f_pathFinder := l_pathFinder
    RETURN NIL

    
METHOD getPathFindingNodeCostInfoFactoryInterface_0() CLASS PathFindingInfo
        RETURN Self:f_pathFindingNodeCostInfoFactoryInterface



