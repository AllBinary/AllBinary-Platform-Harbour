// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS PathGenerator INHERIT JObject
   METHOD initFields_PathGenerator()
   METHOD jifaces()
   METHOD jinit_PathGenerator_0()
   METHOD init_2(l_geographicMapInterface, l_totalPaths)
   METHOD getInstanceNoCache_3(l_geographicMapInterface, l_pathFindingInfo, l_totalPaths)
   METHOD createList_4(l_geographicMapInterface, l_geographicMapCellHistory, l_pathFindingInfo, l_totalPaths)
   METHOD create_3(l_geographicMapInterface, l_pathFindingInfo, l_totalPaths)
   METHOD createN_4(l_geographicMapInterface, l_pathFindingInfo, l_totalPaths, l_multipassState)
   METHOD isValid_2(l_pathList, l_geographicMapCellHistory)
ENDCLASS

CREATE CLASS PathGenerator_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PathGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathGenerator_jstatics
    ::f_SINGLETON := PathGenerator():jinit_PathGenerator_0()
   RETURN Self

METHOD initFields_PathGenerator() CLASS PathGenerator
   PathGenerator_jcls()
   RETURN Self

METHOD jifaces() CLASS PathGenerator
   RETURN " PathGeneratorInterface " + ::JObject:jifaces()

    
METHOD getInstance_0() CLASS PathGenerator_jstatics
        RETURN PathGenerator_jcls():f_SINGLETON

    
METHOD jinit_PathGenerator_0() CLASS PathGenerator
   ::JObject:jinit_JObject_0()
   ::initFields_PathGenerator()
   RETURN Self

    
METHOD init_2(l_geographicMapInterface, l_totalPaths) CLASS PathGenerator
    RETURN NIL

    
METHOD getInstanceNoCache_3(l_geographicMapInterface, l_pathFindingInfo, l_totalPaths) CLASS PathGenerator
   LOCAL l_geographicMapCellPositionBasicArrayList
        l_geographicMapCellPositionBasicArrayList := ::create_3( l_geographicMapInterface, l_pathFindingInfo, l_totalPaths )
        RETURN l_geographicMapCellPositionBasicArrayList

    
METHOD createList_4(l_geographicMapInterface, l_geographicMapCellHistory, l_pathFindingInfo, l_totalPaths) CLASS PathGenerator
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD create_3(l_geographicMapInterface, l_pathFindingInfo, l_totalPaths) CLASS PathGenerator
   LOCAL l_startPathFindingNodeList, l_endPathFindingNodeList, l_geographicPathFinderInterface, l_geographicMapCellPositionBasicArrayList
        l_startPathFindingNodeList := l_pathFindingInfo:getStartPathFindingNodeList_0()
        l_endPathFindingNodeList := l_pathFindingInfo:getEndPathFindingNodeList_0()
        l_geographicPathFinderInterface := l_pathFindingInfo:getPathFinder_0()
        l_geographicMapCellPositionBasicArrayList := l_geographicPathFinderInterface:searchTotalPath_3( l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths )
        RETURN l_geographicMapCellPositionBasicArrayList

    
METHOD createN_4(l_geographicMapInterface, l_pathFindingInfo, l_totalPaths, l_multipassState) CLASS PathGenerator
   LOCAL l_startPathFindingNodeList, l_endPathFindingNodeList, l_geographicPathFinderInterface, l_geographicMapCellPositionBasicArrayList
        l_startPathFindingNodeList := l_pathFindingInfo:getStartPathFindingNodeList_0()
        l_endPathFindingNodeList := l_pathFindingInfo:getEndPathFindingNodeList_0()
        l_geographicPathFinderInterface := l_pathFindingInfo:getPathFinder_0()
        l_geographicMapCellPositionBasicArrayList := l_geographicPathFinderInterface:searchTotalPathN_4( l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths, l_multipassState )
        RETURN l_geographicMapCellPositionBasicArrayList

    
METHOD isValid_2(l_pathList, l_geographicMapCellHistory) CLASS PathGenerator
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



