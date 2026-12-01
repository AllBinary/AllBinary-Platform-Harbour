// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS PathFindingInfoFactory INHERIT BasePathFindingInfoFactory
   VAR f_pathFindingInfo
   VAR f_pathFinder
   METHOD initFields_PathFindingInfoFactory()
   METHOD jinit_PathFindingInfoFactory_0()
   METHOD getInstancePathFindingInfo_2(l_geographicMapInterface, l_mapArray)
   METHOD init_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray)
   METHOD buildPathFindingNodesForCellPosition_4(l_geographicMapInterface, l_pathFindingInfo, l_mapArray, l_cellPosition)
   METHOD buildPathFindingNodes_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray)
ENDCLASS

CREATE CLASS PathFindingInfoFactory_jstatics
   VAR f_instance
   VAR f_MAX INIT 32768
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD initMax_1(l_max)
ENDCLASS

FUNCTION PathFindingInfoFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingInfoFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingInfoFactory_jstatics
    ::f_instance := PathFindingInfoFactory():jinit_PathFindingInfoFactory_0()
   RETURN Self

METHOD initFields_PathFindingInfoFactory() CLASS PathFindingInfoFactory
   PathFindingInfoFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS PathFindingInfoFactory_jstatics
        RETURN PathFindingInfoFactory_jcls():f_instance

    
METHOD initMax_1(l_max) CLASS PathFindingInfoFactory_jstatics
        PathFindingInfoFactory_jcls():f_MAX := l_max
    RETURN NIL

    
METHOD jinit_PathFindingInfoFactory_0() CLASS PathFindingInfoFactory
   ::BasePathFindingInfoFactory:jinit_BasePathFindingInfoFactory_0()
   ::initFields_PathFindingInfoFactory()
        Self:f_pathFindingInfo := PathFindingInfo():jinit_PathFindingInfo_3( PathFindingNodeCostInfoFactory():jinit_PathFindingNodeCostInfoFactory_1( PathFindingInfoFactory_jcls():f_MAX ), BasicArrayListS():jinit_BasicArrayListS_1( 1 ), BasicArrayListS():jinit_BasicArrayListS_1( 1 ) )
        Self:f_pathFinder := PathFinder():jinit_PathFinder_0()
   RETURN Self

    
METHOD getInstancePathFindingInfo_2(l_geographicMapInterface, l_mapArray) CLASS PathFindingInfoFactory
   LOCAL l_pathFindingInfo
        l_pathFindingInfo := PathFindingInfo():jinit_PathFindingInfo_3( Self:f_pathFindingInfo:getPathFindingNodeCostInfoFactoryInterface_0(), BasicArrayListS():jinit_BasicArrayListS_1( 1 ), BasicArrayListS():jinit_BasicArrayListS_1( 1 ) )
        RaceTrackRoadsGeographicMapCellH_96c38fec7f_jcls():getInstance_0():init_0()
        ::init_3( l_geographicMapInterface, l_pathFindingInfo, l_mapArray )
        Self:f_pathFinder:init_1( l_geographicMapInterface )
        l_pathFindingInfo:setPathFinder_1( Self:f_pathFinder )
        RETURN l_pathFindingInfo

    
METHOD init_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray) CLASS PathFindingInfoFactory
        ::BasePathFindingInfoFactory:init_3( l_geographicMapInterface, l_pathFindingInfo, l_mapArray )
        ::buildPathFindingNodes_3( l_geographicMapInterface, l_pathFindingInfo, l_mapArray )
    RETURN NIL

    
METHOD buildPathFindingNodesForCellPosition_4(l_geographicMapInterface, l_pathFindingInfo, l_mapArray, l_cellPosition) CLASS PathFindingInfoFactory
    RETURN NIL

    
METHOD buildPathFindingNodes_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray) CLASS PathFindingInfoFactory
   LOCAL l_geographicMapCellPositionFactory, l_allBinaryTiledLayer, l_totalColumns, l_totalRows, l_column, jvforN71936, l_row, jvforN71944
        l_geographicMapCellPositionFactory := l_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        l_allBinaryTiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_totalColumns := l_allBinaryTiledLayer:getColumns_0()
        l_totalRows := l_allBinaryTiledLayer:getRows_0()
        l_column := 0
        jvforN71936 := .T.
        DO WHILE IIF( jvforN71936, ( jvforN71936 := .F., .T. ), ( l_column++, .T. ) ) .AND. ( ( l_column < l_totalColumns ) )
            l_row := 0
            jvforN71944 := .T.
            DO WHILE IIF( jvforN71944, ( jvforN71944 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row < l_totalRows ) )
                ::buildPathFindingNodesForCellPosition_4( l_geographicMapInterface, l_pathFindingInfo, l_mapArray, l_geographicMapCellPositionFactory:getAt_2( l_column, l_row ) )
            ENDDO
        ENDDO
    RETURN NIL



